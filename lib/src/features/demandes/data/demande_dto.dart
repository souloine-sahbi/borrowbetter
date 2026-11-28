import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DemandeDto {
  const new({
    this.objetId,
    this.objetTitre,
    this.proprietaireId,
    this.emprunteurId,
    this.emprunteurNom,
    this.dateDebut,
    this.dateRetourPrevue,
    this.statut,
    this.message,
    this.createdAt,
    this.updatedAt,
    this.adresseCite,
    this.adresseRue,
  });

  final String? objetId;
  final String? objetTitre;
  final String? proprietaireId;
  final String? emprunteurId;
  final String? emprunteurNom;
  final DateTime? dateDebut;
  final DateTime? dateRetourPrevue;
  final String? statut;
  final String? message;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? adresseCite;
  final String? adresseRue;

  /// Les valeurs par défaut se décident ici et nulle part ailleurs.
  Demande versDomaine(String id) {
    final maintenant = DateTime.now();
    final debut = dateDebut ?? maintenant;
    final cite = adresseCite;
    return Demande(
      id: id,
      objetId: objetId ?? '',
      objetTitre: objetTitre ?? '',
      proprietaireId: proprietaireId ?? '',
      emprunteurId: emprunteurId ?? '',
      emprunteurNom: emprunteurNom ?? '',
      dateDebut: debut,
      dateRetourPrevue: dateRetourPrevue ?? debut,
      statut:
          StatutDemande.values.asNameMap()[statut] ?? StatutDemande.enAttente,
      message: message ?? '',
      createdAt: createdAt ?? maintenant,
      updatedAt: updatedAt ?? createdAt ?? maintenant,
      adresseRemise: cite == null ? null : (cite: cite, rue: adresseRue ?? ''),
    );
  }
}

String? _texte(Object? valeur) => valeur is String ? valeur : null;

DateTime? _date(Object? valeur) => valeur is Timestamp ? valeur.toDate() : null;

/// Lit un document Firestore sans rien supposer : tout champ peut manquer
/// ou avoir un type inattendu.
DemandeDto demandeDtoDepuisMap(Map<String, dynamic> map) {
  final adresse = map['adresseRemise'];
  final carte = adresse is Map<String, dynamic> ? adresse : null;
  return DemandeDto(
    objetId: _texte(map['objetId']),
    objetTitre: _texte(map['objetTitre']),
    proprietaireId: _texte(map['proprietaireId']),
    emprunteurId: _texte(map['emprunteurId']),
    emprunteurNom: _texte(map['emprunteurNom']),
    dateDebut: _date(map['dateDebut']),
    dateRetourPrevue: _date(map['dateRetourPrevue']),
    statut: _texte(map['statut']),
    message: _texte(map['message']),
    createdAt: _date(map['createdAt']),
    updatedAt: _date(map['updatedAt']),
    adresseCite: _texte(carte?['cite']),
    adresseRue: _texte(carte?['rue']),
  );
}
