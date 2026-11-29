import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/demandes/domain/filtre_demandes.dart';
import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:flutter_test/flutter_test.dart';

Demande _demande(String id, StatutDemande statut) => Demande(
  id: id,
  objetId: 'o',
  objetTitre: 'Perceuse',
  proprietaireId: 'p',
  emprunteurId: 'e',
  emprunteurNom: 'Sami',
  dateDebut: DateTime(2026, 12, 10),
  dateRetourPrevue: DateTime(2026, 12, 12),
  statut: statut,
  createdAt: DateTime(2026, 11),
  updatedAt: DateTime(2026, 11, 2),
);

void main() {
  final toutes = [
    for (final statut in StatutDemande.values) _demande(statut.name, statut),
  ];

  test('actives : en attente, acceptée et en cours', () {
    final ids = filtrerDemandes(
      toutes,
      PeriodeDemandes.actives,
    ).map((demande) => demande.id);
    expect(ids, ['enAttente', 'acceptee', 'enCours']);
  });

  test('historique : refusée, annulée et terminée', () {
    final ids = filtrerDemandes(
      toutes,
      PeriodeDemandes.historique,
    ).map((demande) => demande.id);
    expect(ids, ['refusee', 'annulee', 'terminee']);
  });

  test('chaque statut est dans exactement une des deux listes', () {
    final actives = filtrerDemandes(toutes, PeriodeDemandes.actives);
    final historique = filtrerDemandes(toutes, PeriodeDemandes.historique);
    expect(actives.length + historique.length, toutes.length);
  });

  test('liste vide : rien à filtrer', () {
    expect(filtrerDemandes(const [], PeriodeDemandes.actives), isEmpty);
  });
}
