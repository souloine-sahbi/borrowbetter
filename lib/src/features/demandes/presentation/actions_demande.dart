import 'package:borrowbetter/src/features/auth/data/depot_auth.dart';
import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:borrowbetter/src/features/demandes/presentation/demandes_providers.dart';
import 'package:borrowbetter/src/features/notifications/domain/notification_pour.dart';
import 'package:borrowbetter/src/features/notifications/presentation/notifications_providers.dart';
import 'package:borrowbetter/src/features/objets/presentation/objets_providers.dart';
import 'package:borrowbetter/src/features/profil/presentation/providers/utilisateur_providers.dart';
import 'package:borrowbetter/src/shared/domain/failure.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ActionsDemande extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> _executer(
    Demande demande,
    StatutDemande vers,
    Future<void> Function() action,
  ) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await action();
      await _prevenir(demande, vers);
      ref.invalidate(demandeProvider(demande.id));
    });
  }

  Future<void> _prevenir(Demande demande, StatutDemande vers) async {
    final compte = ref.read(etatAuthProvider).value;
    if (compte == null) return;
    final nom =
        ref.read(utilisateurCourantProvider).value?.nom ??
        compte.displayName ??
        '';
    final brouillon = notificationPour(
      demande: demande,
      vers: vers,
      acteurNom: nom,
    );
    if (brouillon == null) return;
    try {
      await ref
          .read(depotNotificationsProvider)
          .creer(brouillon, auteurId: compte.uid);
    } on Failure {
      // Le changement de statut reste réussi sans notification.
    }
  }

  Future<void> accepter(Demande demande) => _executer(
    demande,
    StatutDemande.acceptee,
    () async {
      final adresse = await ref
          .read(depotObjetsProvider)
          .lireAdresse(demande.objetId);
      await ref.read(depotDemandesProvider).accepter(demande, adresse: adresse);
    },
  );

  Future<void> changer(Demande demande, StatutDemande vers, RoleDemande role) =>
      _executer(
        demande,
        vers,
        () => ref
            .read(depotDemandesProvider)
            .changerStatut(demande.id, vers, role: role),
      );
}

// Riverpod ne fournit pas de nom stable pour ce type auto-dispose.
// ignore: specify_nonobvious_property_types
final actionsDemandeProvider =
    AsyncNotifierProvider.autoDispose<ActionsDemande, void>(ActionsDemande.new);
