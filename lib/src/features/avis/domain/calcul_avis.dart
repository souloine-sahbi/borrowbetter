import 'package:borrowbetter/src/features/avis/domain/avis.dart';
import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';

const noteMin = 1;
const noteMax = 5;
const commentaireMax = 300;

bool peutLaisserAvis(Demande demande, String? uid) =>
    uid != null &&
    uid == demande.emprunteurId &&
    demande.statut == StatutDemande.terminee;

bool noteValide(int? note) =>
    note != null && note >= noteMin && note <= noteMax;

String idAvis(String demandeId, String auteurId) => '${demandeId}_$auteurId';

double? moyenneNotes(Iterable<Avis> avis) {
  if (avis.isEmpty) return null;
  final somme = avis.fold<int>(0, (total, avis) => total + avis.note);
  return somme / avis.length;
}
