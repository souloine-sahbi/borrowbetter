import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:borrowbetter/src/features/notifications/domain/notification_pour.dart';
import 'package:borrowbetter/src/features/notifications/domain/type_notification.dart';
import 'package:flutter_test/flutter_test.dart';

final _demande = Demande(
  id: 'd1',
  objetId: 'o1',
  objetTitre: 'Perceuse',
  proprietaireId: 'prop',
  emprunteurId: 'emp',
  emprunteurNom: 'Sami',
  dateDebut: DateTime(2026, 12, 10),
  dateRetourPrevue: DateTime(2026, 12, 12),
  statut: StatutDemande.enAttente,
  createdAt: DateTime(2026, 11),
  updatedAt: DateTime(2026, 11, 2),
);

void main() {
  test('nouvelle demande : le propriétaire est prévenu', () {
    final n = notificationNouvelleDemande(
      demande: BrouillonDemande(
        objetId: 'o1',
        objetTitre: 'Perceuse',
        proprietaireId: 'prop',
        emprunteurNom: 'Sami',
        dateDebut: DateTime(2026, 12, 10),
        dateRetourPrevue: DateTime(2026, 12, 12),
      ),
      demandeId: 'd1',
    );
    expect(n.destinataireId, 'prop');
    expect(n.type, TypeNotification.nouvelleDemande);
    expect(n.demandeId, 'd1');
  });

  test('acceptation, refus, remise et retour préviennent l’emprunteur', () {
    for (final (statut, type) in [
      (StatutDemande.acceptee, TypeNotification.acceptee),
      (StatutDemande.refusee, TypeNotification.refusee),
      (StatutDemande.enCours, TypeNotification.enCours),
      (StatutDemande.terminee, TypeNotification.terminee),
    ]) {
      final n = notificationPour(
        demande: _demande,
        vers: statut,
        acteurNom: 'Souloine',
      );
      expect(n?.destinataireId, 'emp', reason: '$statut');
      expect(n?.type, type, reason: '$statut');
      expect(n?.acteurNom, 'Souloine');
    }
  });

  test('annulation : le propriétaire est prévenu', () {
    final n = notificationPour(
      demande: _demande,
      vers: StatutDemande.annulee,
      acteurNom: 'Sami',
    );
    expect(n?.destinataireId, 'prop');
    expect(n?.type, TypeNotification.annulee);
  });

  test('retour en attente : aucune notification', () {
    expect(
      notificationPour(
        demande: _demande,
        vers: StatutDemande.enAttente,
        acteurNom: 'x',
      ),
      isNull,
    );
  });
}
