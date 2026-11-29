import 'package:borrowbetter/src/features/auth/data/depot_auth.dart';
import 'package:borrowbetter/src/features/avis/domain/avis.dart';
import 'package:borrowbetter/src/features/avis/domain/depot_avis.dart';
import 'package:borrowbetter/src/features/avis/presentation/avis_providers.dart';
import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:borrowbetter/src/features/notifications/domain/depot_notifications.dart';
import 'package:borrowbetter/src/features/notifications/domain/notification_app.dart';
import 'package:borrowbetter/src/features/notifications/presentation/notifications_providers.dart';
import 'package:borrowbetter/src/shared/domain/failure.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FauxUtilisateur implements User {
  new(this.uid);

  @override
  final String uid;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FauxDepotAvis implements DepotAvis {
  final crees = <(BrouillonAvis, String)>[];

  @override
  Future<void> creer(
    BrouillonAvis brouillon, {
    required String auteurId,
  }) async {
    crees.add((brouillon, auteurId));
  }

  @override
  Future<Avis?> donne({
    required String demandeId,
    required String auteurId,
  }) async => null;

  @override
  Stream<List<Avis>> surveillerRecus(String uid) =>
      const Stream<List<Avis>>.empty();
}

class _FauxDepotNotifications implements DepotNotifications {
  @override
  Future<void> creer(
    BrouillonNotification brouillon, {
    required String auteurId,
  }) async {}

  @override
  Future<void> marquerLue(String id) async {}

  @override
  Future<void> marquerToutesLues(Iterable<String> ids) async {}

  @override
  Stream<List<NotificationApp>> surveiller(String uid) =>
      const Stream<List<NotificationApp>>.empty();
}

final _demande = Demande(
  id: 'd1',
  objetId: 'o1',
  objetTitre: 'Perceuse',
  proprietaireId: 'prop',
  emprunteurId: 'emp',
  emprunteurNom: 'Sami',
  dateDebut: DateTime(2026, 12, 10),
  dateRetourPrevue: DateTime(2026, 12, 12),
  statut: StatutDemande.terminee,
  createdAt: DateTime(2026, 11),
  updatedAt: DateTime(2026, 11),
);

Future<(ProviderContainer, _FauxDepotAvis)> _preparer(String uid) async {
  final depot = _FauxDepotAvis();
  final conteneur =
      ProviderContainer(
          overrides: [
            etatAuthProvider.overrideWith(
              (ref) => Stream<User?>.value(_FauxUtilisateur(uid)),
            ),
            depotAvisProvider.overrideWithValue(depot),
            depotNotificationsProvider.overrideWithValue(
              _FauxDepotNotifications(),
            ),
          ],
        )
        ..listen(etatAuthProvider, (_, _) {})
        ..listen(envoiAvisProvider, (_, _) {});
  addTearDown(conteneur.dispose);
  await conteneur.read(etatAuthProvider.future);
  return (conteneur, depot);
}

void main() {
  test("l'emprunteur note le propriétaire", () async {
    final (conteneur, depot) = await _preparer('emp');
    await conteneur
        .read(envoiAvisProvider.notifier)
        .envoyer(
          demande: _demande,
          note: 5,
          commentaire: 'Top',
          auteurNom: 'Sami',
        );
    expect(conteneur.read(envoiAvisProvider).hasError, isFalse);
    expect(depot.crees.single.$1.destinataireId, 'prop');
    expect(depot.crees.single.$2, 'emp');
  });

  test(
    'le propriétaire ne peut pas noter via le parcours emprunteur',
    () async {
      final (conteneur, depot) = await _preparer('prop');
      await conteneur
          .read(envoiAvisProvider.notifier)
          .envoyer(
            demande: _demande,
            note: 4,
            commentaire: '',
            auteurNom: 'Aya',
          );
      expect(conteneur.read(envoiAvisProvider).error, isA<NonAutorise>());
      expect(depot.crees, isEmpty);
    },
  );

  test('un étranger à la demande est refusé', () async {
    final (conteneur, depot) = await _preparer('intrus');
    await conteneur
        .read(envoiAvisProvider.notifier)
        .envoyer(demande: _demande, note: 5, commentaire: '', auteurNom: 'X');
    expect(conteneur.read(envoiAvisProvider).error, isA<NonAutorise>());
    expect(depot.crees, isEmpty);
  });
}
