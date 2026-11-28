import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';

enum PeriodeDemandes { actives, historique }

/// Les demandes refusées, annulées ou terminées sont dans l'historique.
bool estActive(StatutDemande statut) => switch (statut) {
  StatutDemande.enAttente ||
  StatutDemande.acceptee ||
  StatutDemande.enCours => true,
  StatutDemande.refusee ||
  StatutDemande.annulee ||
  StatutDemande.terminee => false,
};

/// Garde l'ordre reçu, du plus récent au plus ancien.
List<Demande> filtrerDemandes(
  List<Demande> demandes,
  PeriodeDemandes periode,
) => [
  for (final demande in demandes)
    if (estActive(demande.statut) == (periode == PeriodeDemandes.actives))
      demande,
];
