import 'package:borrowbetter/src/features/admin/data/lignes_dto.dart';
import 'package:borrowbetter/src/features/admin/domain/lignes_admin.dart';
import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:borrowbetter/src/features/objets/domain/objet.dart';
import 'package:borrowbetter/src/features/profil/domain/utilisateur.dart';
import 'package:borrowbetter/src/features/signalement/domain/signalement.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('utilisateur : document vide, valeurs par défaut', () {
    final ligne = ligneUtilisateurDepuisMap('u1', {});
    expect(ligne.uid, 'u1');
    expect(ligne.nom, '');
    expect(ligne.statut, StatutCompte.actif);
  });

  test('utilisateur suspendu lu correctement', () {
    final ligne = ligneUtilisateurDepuisMap('u1', {
      'nom': 'Sami',
      'statut': 'suspendu',
      'photoUrl': 'https://example.test/sami.png',
    });
    expect(ligne.statut, StatutCompte.suspendu);
    expect(ligne.nom, 'Sami');
    expect(ligne.photoUrl, 'https://example.test/sami.png');
  });

  test('objet : statut et catégorie inconnus', () {
    final ligne = ligneObjetDepuisMap('o1', {
      'statut': 'bizarre',
      'categorie': 12,
      'titre': 'Perceuse',
    });
    expect(ligne.statut, StatutObjet.disponible);
    expect(ligne.categorie, CategorieObjet.autre);
    expect(ligne.titre, 'Perceuse');
  });

  test('objet masqué lu correctement', () {
    expect(
      ligneObjetDepuisMap('o1', {
        'statut': 'masque',
        'photos': ['https://example.test/outil.png'],
      }).statut,
      StatutObjet.masque,
    );
    expect(
      ligneObjetDepuisMap('o1', {
        'photos': ['https://example.test/outil.png'],
      }).imageUrl,
      'https://example.test/outil.png',
    );
  });

  test('demande : date de retour absente = date de début', () {
    final ligne = ligneDemandeDepuisMap('d1', {'statut': 'acceptee'});
    expect(ligne.statut, StatutDemande.acceptee);
    expect(ligne.dateRetourPrevue, ligne.dateDebut);
  });

  test('signalement : types inattendus ignorés', () {
    final ligne = ligneSignalementDepuisMap('r1', {
      'cibleType': 'utilisateur',
      'motif': 'arnaque',
      'statut': 'traite',
      'description': 5,
    });
    expect(ligne.cible, CibleSignalement.utilisateur);
    expect(ligne.motif, MotifSignalement.arnaque);
    expect(ligne.statut, StatutSignalement.traite);
    expect(ligne.description, '');
  });

  test('signalement vide : ouvert, cible objet', () {
    final ligne = ligneSignalementDepuisMap('r1', {});
    expect(ligne.statut, StatutSignalement.ouvert);
    expect(ligne.cible, CibleSignalement.objet);
  });
}
