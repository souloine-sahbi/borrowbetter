import 'package:borrowbetter/src/features/auth/data/depot_auth.dart';
import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/demandes/presentation/demandes_providers.dart';
import 'package:borrowbetter/src/features/notifications/domain/notification_pour.dart';
import 'package:borrowbetter/src/features/notifications/presentation/notifications_providers.dart';
import 'package:borrowbetter/src/features/objets/domain/objet.dart';
import 'package:borrowbetter/src/features/profil/presentation/providers/utilisateur_providers.dart';
import 'package:borrowbetter/src/shared/domain/failure.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CreationDemande extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> envoyer({
    required Objet objet,
    required DateTimeRange periode,
    required String message,
  }) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final compte = ref.read(etatAuthProvider).value;
      if (compte == null) throw const NonAutorise();
      if (compte.uid == objet.proprietaireId) throw const NonAutorise();
      final nom =
          ref.read(utilisateurCourantProvider).value?.nom ??
          compte.displayName ??
          '';
      final brouillon = BrouillonDemande(
        objetId: objet.id,
        objetTitre: objet.titre,
        proprietaireId: objet.proprietaireId,
        emprunteurNom: nom,
        dateDebut: periode.start,
        dateRetourPrevue: periode.end,
        message: message,
      );
      final demandeId = await ref
          .read(depotDemandesProvider)
          .creer(brouillon, emprunteurId: compte.uid);
      try {
        await ref
            .read(depotNotificationsProvider)
            .creer(
              notificationNouvelleDemande(
                demande: brouillon,
                demandeId: demandeId,
              ),
              auteurId: compte.uid,
            );
      } on Failure {
        // L'enregistrement de la demande reste réussi sans notification.
      }
    });
  }
}

// Le type concret du provider auto-dispose n'est pas exporté.
// ignore: specify_nonobvious_property_types
final creationDemandeProvider =
    AsyncNotifierProvider.autoDispose<CreationDemande, void>(
      CreationDemande.new,
    );
