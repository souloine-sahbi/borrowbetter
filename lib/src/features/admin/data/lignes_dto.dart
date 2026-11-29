import 'package:borrowbetter/src/features/admin/domain/lignes_admin.dart';
import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:borrowbetter/src/features/objets/domain/objet.dart';
import 'package:borrowbetter/src/features/profil/domain/utilisateur.dart';
import 'package:borrowbetter/src/features/signalement/domain/signalement.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

String _texte(Object? valeur) => valeur is String ? valeur : '';

String? _image(Object? valeur) {
  if (valeur is String && valeur.isNotEmpty) return valeur;
  if (valeur is List && valeur.isNotEmpty && valeur.first is String) {
    final url = valeur.first as String;
    return url.isEmpty ? null : url;
  }
  return null;
}

DateTime _date(Object? valeur) =>
    valeur is Timestamp ? valeur.toDate() : DateTime.now();

T _enum<T extends Enum>(List<T> valeurs, Object? nom, T parDefaut) =>
    valeurs.asNameMap()[nom] ?? parDefaut;

/// Les quatre fonctions lisent un document sans rien supposer : tout champ
/// peut manquer ou avoir un type inattendu.
LigneUtilisateur ligneUtilisateurDepuisMap(
  String id,
  Map<String, dynamic> map,
) => LigneUtilisateur(
  uid: id,
  nom: _texte(map['nom']),
  email: _texte(map['email']),
  photoUrl: _image(map['photoUrl']),
  statut: _enum(StatutCompte.values, map['statut'], StatutCompte.actif),
  creeLe: _date(map['creeLe']),
);

LigneObjet ligneObjetDepuisMap(String id, Map<String, dynamic> map) =>
    LigneObjet(
      id: id,
      titre: _texte(map['titre']),
      proprietaireNom: _texte(map['proprietaireNom']),
      imageUrl: _image(map['photos']),
      categorie: _enum(
        CategorieObjet.values,
        map['categorie'],
        CategorieObjet.autre,
      ),
      statut: _enum(StatutObjet.values, map['statut'], StatutObjet.disponible),
      creeLe: _date(map['creeLe']),
    );

LigneDemande ligneDemandeDepuisMap(String id, Map<String, dynamic> map) {
  final debut = _date(map['dateDebut']);
  return LigneDemande(
    id: id,
    objetTitre: _texte(map['objetTitre']),
    emprunteurNom: _texte(map['emprunteurNom']),
    statut: _enum(StatutDemande.values, map['statut'], StatutDemande.enAttente),
    dateDebut: debut,
    dateRetourPrevue: map['dateRetourPrevue'] is Timestamp
        ? _date(map['dateRetourPrevue'])
        : debut,
  );
}

LigneSignalement ligneSignalementDepuisMap(
  String id,
  Map<String, dynamic> map,
) => LigneSignalement(
  id: id,
  cible: _enum(
    CibleSignalement.values,
    map['cibleType'],
    CibleSignalement.objet,
  ),
  cibleId: _texte(map['cibleId']),
  motif: _enum(MotifSignalement.values, map['motif'], MotifSignalement.autre),
  description: _texte(map['description']),
  statut: _enum(
    StatutSignalement.values,
    map['statut'],
    StatutSignalement.ouvert,
  ),
  creeLe: _date(map['creeLe']),
);
