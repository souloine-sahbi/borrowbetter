import 'package:borrowbetter/src/features/notifications/data/notification_dto.dart';
import 'package:borrowbetter/src/features/notifications/domain/type_notification.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('document complet lu correctement', () {
    final n = notificationDtoDepuisMap({
      'destinataireId': 'u1',
      'type': 'acceptee',
      'demandeId': 'd1',
      'objetTitre': 'Perceuse',
      'acteurNom': 'Souloine',
      'lu': true,
    }).versDomaine('n1');
    expect(n?.type, TypeNotification.acceptee);
    expect(n?.lu, isTrue);
    expect(n?.objetTitre, 'Perceuse');
  });

  test('type inconnu ou demande manquante : ignorée', () {
    expect(
      notificationDtoDepuisMap({'type': 'bizarre', 'demandeId': 'd1'})
          .versDomaine('n1'),
      isNull,
    );
    expect(
      notificationDtoDepuisMap({'type': 'acceptee'}).versDomaine('n1'),
      isNull,
    );
  });

  test('champs absents ou de mauvais type : valeurs par défaut', () {
    final n = notificationDtoDepuisMap({
      'type': 'refusee',
      'demandeId': 'd1',
      'lu': 'oui',
      'acteurNom': 3,
    }).versDomaine('n1');
    expect(n?.lu, isFalse);
    expect(n?.acteurNom, '');
  });
}
