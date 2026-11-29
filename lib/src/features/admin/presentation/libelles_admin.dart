import 'package:borrowbetter/src/features/admin/domain/lignes_admin.dart';
import 'package:borrowbetter/src/features/objets/domain/objet.dart';
import 'package:borrowbetter/src/features/profil/domain/utilisateur.dart';
import 'package:borrowbetter/src/features/signalement/domain/signalement.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

String libelleStatutCompte(AppLocalizations t, StatutCompte statut) =>
    switch (statut) {
      StatutCompte.actif => t.adminStatutActif,
      StatutCompte.suspendu => t.adminStatutSuspendu,
    };

String libelleStatutObjet(AppLocalizations t, StatutObjet statut) =>
    switch (statut) {
      StatutObjet.disponible => t.adminObjetDisponible,
      StatutObjet.indisponible => t.adminObjetIndisponible,
      StatutObjet.enAttenteModeration => t.adminObjetModeration,
      StatutObjet.masque => t.adminObjetMasque,
    };

String libelleStatutSignalement(AppLocalizations t, StatutSignalement s) =>
    switch (s) {
      StatutSignalement.ouvert => t.adminSignalementOuvert,
      StatutSignalement.traite => t.adminSignalementTraite,
    };

String libelleMotif(AppLocalizations t, MotifSignalement motif) =>
    switch (motif) {
      MotifSignalement.contenuInapproprie => t.motifContenu,
      MotifSignalement.arnaque => t.motifArnaque,
      MotifSignalement.inexistant => t.motifInexistant,
      MotifSignalement.comportement => t.motifComportement,
      MotifSignalement.autre => t.motifAutre,
    };

String libelleCible(AppLocalizations t, CibleSignalement cible) =>
    switch (cible) {
      CibleSignalement.objet => t.adminCibleObjet,
      CibleSignalement.utilisateur => t.adminCibleUtilisateur,
    };

/// Demande confirmation avant une action de modération.
Future<bool> confirmerAction(BuildContext context) async {
  final textes = AppLocalizations.of(context);
  final reponse = await showDialog<bool>(
    context: context,
    builder: (dialogue) => AlertDialog(
      title: Text(textes.adminConfirmerQuestion),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogue).pop(false),
          child: Text(textes.demandeRetour),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialogue).pop(true),
          child: Text(textes.demandeConfirmer),
        ),
      ],
    ),
  );
  return reponse ?? false;
}
