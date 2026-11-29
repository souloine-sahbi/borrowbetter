import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:borrowbetter/src/features/notifications/domain/notification_app.dart';
import 'package:borrowbetter/src/features/notifications/domain/type_notification.dart';

BrouillonNotification notificationNouvelleDemande({
  required BrouillonDemande demande,
  required String demandeId,
}) => BrouillonNotification(
  destinataireId: demande.proprietaireId,
  type: TypeNotification.nouvelleDemande,
  demandeId: demandeId,
  objetTitre: demande.objetTitre,
  acteurNom: demande.emprunteurNom,
);

BrouillonNotification? notificationPour({
  required Demande demande,
  required StatutDemande vers,
  required String acteurNom,
}) {
  BrouillonNotification vers_(String destinataire, TypeNotification type) =>
      BrouillonNotification(
        destinataireId: destinataire,
        type: type,
        demandeId: demande.id,
        objetTitre: demande.objetTitre,
        acteurNom: acteurNom,
      );

  return switch (vers) {
    StatutDemande.enAttente => null,
    StatutDemande.acceptee => vers_(
      demande.emprunteurId,
      TypeNotification.acceptee,
    ),
    StatutDemande.refusee => vers_(
      demande.emprunteurId,
      TypeNotification.refusee,
    ),
    StatutDemande.enCours => vers_(
      demande.emprunteurId,
      TypeNotification.enCours,
    ),
    StatutDemande.terminee => vers_(
      demande.emprunteurId,
      TypeNotification.terminee,
    ),
    StatutDemande.annulee => vers_(
      demande.proprietaireId,
      TypeNotification.annulee,
    ),
  };
}
