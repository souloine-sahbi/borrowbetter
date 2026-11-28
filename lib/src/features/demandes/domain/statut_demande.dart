enum StatutDemande { enAttente, acceptee, refusee, annulee, enCours, terminee }

enum RoleDemande { emprunteur, proprietaire }

/// Transitions autorisées. Les règles Firestore appliquent les mêmes.
bool transitionAutorisee({
  required StatutDemande de,
  required StatutDemande vers,
  required RoleDemande role,
}) => switch ((de, vers, role)) {
  (StatutDemande.enAttente, StatutDemande.annulee, RoleDemande.emprunteur) =>
    true,
  (StatutDemande.enAttente, StatutDemande.acceptee, RoleDemande.proprietaire) =>
    true,
  (StatutDemande.enAttente, StatutDemande.refusee, RoleDemande.proprietaire) =>
    true,
  (StatutDemande.acceptee, StatutDemande.enCours, RoleDemande.proprietaire) =>
    true,
  (StatutDemande.enCours, StatutDemande.terminee, RoleDemande.proprietaire) =>
    true,
  _ => false,
};

/// Une demande « active » bloque les dates de l'objet.
bool bloqueLesDates(StatutDemande statut) =>
    statut == StatutDemande.acceptee || statut == StatutDemande.enCours;
