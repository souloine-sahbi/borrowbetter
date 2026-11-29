import 'package:borrowbetter/src/features/avis/data/avis_dto.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('document complet lu correctement', () {
    final avis = avisDtoDepuisMap({
      'demandeId': 'd1',
      'auteurId': 'u1',
      'auteurNom': 'Sami',
      'destinataireId': 'u2',
      'objetTitre': 'Perceuse',
      'note': 4,
      'commentaire': 'Très bien',
    }).versDomaine('d1_u1');
    expect(avis?.note, 4);
    expect(avis?.commentaire, 'Très bien');
    expect(avis?.destinataireId, 'u2');
  });

  test('note absente, invalide ou de mauvais type : ignorée', () {
    expect(avisDtoDepuisMap({'demandeId': 'd'}).versDomaine('x'), isNull);
    expect(
      avisDtoDepuisMap({'demandeId': 'd', 'note': 9}).versDomaine('x'),
      isNull,
    );
    expect(
      avisDtoDepuisMap({'demandeId': 'd', 'note': 'cinq'}).versDomaine('x'),
      isNull,
    );
  });

  test('champs texte absents : valeurs par défaut', () {
    final avis = avisDtoDepuisMap({'note': 3}).versDomaine('x');
    expect(avis?.auteurNom, '');
    expect(avis?.commentaire, '');
  });
}
