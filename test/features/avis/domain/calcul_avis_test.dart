import 'package:borrowbetter/src/features/avis/domain/avis.dart';
import 'package:borrowbetter/src/features/avis/domain/calcul_avis.dart';
import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:flutter_test/flutter_test.dart';

Avis _avis(int note) => Avis(
  id: 'a$note',
  demandeId: 'd',
  auteurId: 'u',
  auteurNom: 'Sami',
  destinataireId: 'v',
  objetTitre: 'Perceuse',
  note: note,
  creeLe: DateTime(2026, 11),
);

Demande _demande(StatutDemande statut) => Demande(
  id: 'd',
  objetId: 'o',
  objetTitre: 'Perceuse',
  proprietaireId: 'owner',
  emprunteurId: 'borrower',
  emprunteurNom: 'Sami',
  dateDebut: DateTime(2026, 12),
  dateRetourPrevue: DateTime(2026, 12, 2),
  statut: statut,
  createdAt: DateTime(2026, 11),
  updatedAt: DateTime(2026, 11, 2),
);

void main() {
  test('moyenne de plusieurs notes', () {
    expect(moyenneNotes([_avis(5), _avis(4), _avis(3)]), 4);
  });

  test('moyenne avec décimales', () {
    expect(moyenneNotes([_avis(5), _avis(4)]), 4.5);
  });

  test('aucun avis : pas de moyenne', () {
    expect(moyenneNotes(const []), isNull);
  });

  test('seules les notes de 1 à 5 sont valides', () {
    expect(noteValide(null), isFalse);
    expect(noteValide(0), isFalse);
    expect(noteValide(6), isFalse);
    expect(noteValide(1), isTrue);
    expect(noteValide(5), isTrue);
  });

  test("l'identifiant suit le format des règles Firestore", () {
    expect(idAvis('d1', 'u9'), 'd1_u9');
  });

  test('seul l’emprunteur peut noter une demande terminée', () {
    final demande = _demande(StatutDemande.terminee);
    expect(peutLaisserAvis(demande, 'borrower'), isTrue);
    expect(peutLaisserAvis(demande, 'owner'), isFalse);
    expect(peutLaisserAvis(demande, null), isFalse);
  });

  test('une demande non terminée ne peut pas recevoir d’avis', () {
    expect(
      peutLaisserAvis(_demande(StatutDemande.enCours), 'borrower'),
      isFalse,
    );
  });
}
