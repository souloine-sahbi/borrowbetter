import 'package:borrowbetter/src/features/demandes/domain/dates_demande.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final aujourdhui = DateTime(2026, 11, 23, 15, 30);

  group('validerDates', () {
    test('une seule journée est valide', () {
      expect(
        validerDates(
          debut: DateTime(2026, 11, 25),
          retour: DateTime(2026, 11, 25),
          aujourdhui: aujourdhui,
        ),
        isNull,
      );
    });

    test("commencer aujourd'hui est valide, même après minuit", () {
      expect(
        validerDates(
          debut: DateTime(2026, 11, 23),
          retour: DateTime(2026, 11, 24),
          aujourdhui: aujourdhui,
        ),
        isNull,
      );
    });

    test('un début passé est refusé', () {
      expect(
        validerDates(
          debut: DateTime(2026, 11, 22),
          retour: DateTime(2026, 11, 25),
          aujourdhui: aujourdhui,
        ),
        ErreurDates.debutPasse,
      );
    });

    test('un retour avant le début est refusé', () {
      expect(
        validerDates(
          debut: DateTime(2026, 11, 26),
          retour: DateTime(2026, 11, 25),
          aujourdhui: aujourdhui,
        ),
        ErreurDates.retourAvantDebut,
      );
    });
  });

  group('periodesSeChevauchent', () {
    final d = DateTime(2026, 12, 10);
    final f = DateTime(2026, 12, 15);

    test('périodes disjointes', () {
      expect(
        periodesSeChevauchent(
          d,
          f,
          DateTime(2026, 12, 16),
          DateTime(2026, 12, 20),
        ),
        isFalse,
      );
    });

    test('une journée commune suffit (bornes incluses)', () {
      expect(
        periodesSeChevauchent(
          d,
          f,
          DateTime(2026, 12, 15),
          DateTime(2026, 12, 20),
        ),
        isTrue,
      );
    });

    test('une période contenue dans une autre', () {
      expect(
        periodesSeChevauchent(
          d,
          f,
          DateTime(2026, 12, 11),
          DateTime(2026, 12, 12),
        ),
        isTrue,
      );
    });

    test("l'heure n'a aucune influence", () {
      expect(
        periodesSeChevauchent(
          DateTime(2026, 12, 10, 8),
          DateTime(2026, 12, 12, 20),
          DateTime(2026, 12, 13, 1),
          DateTime(2026, 12, 14),
        ),
        isFalse,
      );
    });
  });
}
