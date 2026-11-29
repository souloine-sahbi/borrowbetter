import 'package:borrowbetter/src/features/auth/data/depot_auth.dart';
import 'package:borrowbetter/src/features/avis/data/depot_avis_firestore.dart';
import 'package:borrowbetter/src/features/avis/domain/avis.dart';
import 'package:borrowbetter/src/features/avis/domain/calcul_avis.dart';
import 'package:borrowbetter/src/features/avis/domain/depot_avis.dart';
import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/notifications/domain/notification_app.dart';
import 'package:borrowbetter/src/features/notifications/domain/type_notification.dart';
import 'package:borrowbetter/src/features/notifications/presentation/notifications_providers.dart';
import 'package:borrowbetter/src/shared/domain/failure.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final depotAvisProvider = Provider<DepotAvis>(
  (ref) => DepotAvisFirestore(FirebaseFirestore.instance),
);

// Riverpod n'exporte pas de type stable pour les providers family auto-dispose.
// ignore: specify_nonobvious_property_types
final avisRecusProvider = StreamProvider.autoDispose.family<List<Avis>, String>(
  (ref, uid) {
    final compte = ref.watch(etatAuthProvider).value;
    if (compte == null) return const Stream<List<Avis>>.empty();
    return ref.watch(depotAvisProvider).surveillerRecus(uid);
  },
);

// Riverpod n'exporte pas de type stable pour les providers family auto-dispose.
// ignore: specify_nonobvious_property_types
final monAvisProvider = FutureProvider.autoDispose.family<Avis?, String>((
  ref,
  demandeId,
) {
  final compte = ref.watch(etatAuthProvider).value;
  if (compte == null) return null;
  return ref
      .watch(depotAvisProvider)
      .donne(demandeId: demandeId, auteurId: compte.uid);
}, retry: (nombre, erreur) => null);

// La fiche de demande permet au propriétaire de lire l'avis de l'emprunteur.
// ignore: specify_nonobvious_property_types
final avisParAuteurProvider = FutureProvider.autoDispose
    .family<Avis?, (String, String)>((ref, identifiants) {
      return ref
          .watch(depotAvisProvider)
          .donne(demandeId: identifiants.$1, auteurId: identifiants.$2);
    }, retry: (nombre, erreur) => null);

class EnvoiAvis extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> envoyer({
    required Demande demande,
    required int note,
    required String commentaire,
    required String auteurNom,
  }) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final compte = ref.read(etatAuthProvider).value;
      if (compte == null) throw const NonAutorise();
      if (!peutLaisserAvis(demande, compte.uid)) {
        throw const NonAutorise();
      }
      await ref
          .read(depotAvisProvider)
          .creer(
            BrouillonAvis(
              demandeId: demande.id,
              destinataireId: demande.proprietaireId,
              auteurNom: auteurNom,
              objetTitre: demande.objetTitre,
              note: note,
              commentaire: commentaire,
            ),
            auteurId: compte.uid,
          );
      try {
        await ref
            .read(depotNotificationsProvider)
            .creer(
              BrouillonNotification(
                destinataireId: demande.proprietaireId,
                type: TypeNotification.avisRecu,
                demandeId: demande.id,
                objetTitre: demande.objetTitre,
                acteurNom: auteurNom,
              ),
              auteurId: compte.uid,
            );
      } on Failure {
        // L'avis est enregistré ; seule la notification peut manquer.
      }
      ref.invalidate(monAvisProvider(demande.id));
    });
  }
}

// Riverpod n'exporte pas de type stable pour les providers auto-dispose.
// ignore: specify_nonobvious_property_types
final envoiAvisProvider = AsyncNotifierProvider.autoDispose<EnvoiAvis, void>(
  EnvoiAvis.new,
);
