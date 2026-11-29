import 'package:borrowbetter/src/features/avis/domain/avis.dart';
import 'package:borrowbetter/src/features/avis/domain/calcul_avis.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AvisDto {
  const new({
    this.demandeId,
    this.auteurId,
    this.auteurNom,
    this.destinataireId,
    this.objetTitre,
    this.note,
    this.commentaire,
    this.creeLe,
  });

  final String? demandeId;
  final String? auteurId;
  final String? auteurNom;
  final String? destinataireId;
  final String? objetTitre;
  final int? note;
  final String? commentaire;
  final DateTime? creeLe;

  Avis? versDomaine(String id) {
    final valeur = note;
    if (!noteValide(valeur)) return null;
    return Avis(
      id: id,
      demandeId: demandeId ?? '',
      auteurId: auteurId ?? '',
      auteurNom: auteurNom ?? '',
      destinataireId: destinataireId ?? '',
      objetTitre: objetTitre ?? '',
      note: valeur!,
      commentaire: commentaire ?? '',
      creeLe: creeLe ?? DateTime.now(),
    );
  }
}

String? _texte(Object? valeur) => valeur is String ? valeur : null;

AvisDto avisDtoDepuisMap(Map<String, dynamic> map) {
  final note = map['note'];
  final creeLe = map['creeLe'];
  return AvisDto(
    demandeId: _texte(map['demandeId']),
    auteurId: _texte(map['auteurId']),
    auteurNom: _texte(map['auteurNom']),
    destinataireId: _texte(map['destinataireId']),
    objetTitre: _texte(map['objetTitre']),
    note: note is int ? note : null,
    commentaire: _texte(map['commentaire']),
    creeLe: creeLe is Timestamp ? creeLe.toDate() : null,
  );
}
