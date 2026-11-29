import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/widgets/badge_statut.dart';

/// Convertit le statut métier vers l'enum d'affichage de `BadgeStatut`.
StatutBadge badgeDe(StatutDemande statut) => switch (statut) {
  StatutDemande.enAttente => StatutBadge.enAttente,
  StatutDemande.acceptee => StatutBadge.acceptee,
  StatutDemande.refusee => StatutBadge.refusee,
  StatutDemande.annulee => StatutBadge.annulee,
  StatutDemande.enCours => StatutBadge.enCours,
  StatutDemande.terminee => StatutBadge.rendue,
};

String libelleStatutDemande(AppLocalizations textes, StatutDemande statut) =>
    switch (statut) {
      StatutDemande.enAttente => textes.statutEnAttente,
      StatutDemande.acceptee => textes.statutAcceptee,
      StatutDemande.refusee => textes.statutRefusee,
      StatutDemande.annulee => textes.statutAnnulee,
      StatutDemande.enCours => textes.statutEnCours,
      StatutDemande.terminee => textes.statutRendue,
    };
