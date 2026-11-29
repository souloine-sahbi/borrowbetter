import 'package:borrowbetter/src/features/notifications/data/notification_dto.dart';
import 'package:borrowbetter/src/features/notifications/domain/depot_notifications.dart';
import 'package:borrowbetter/src/features/notifications/domain/notification_app.dart';
import 'package:borrowbetter/src/shared/data/avec_delai.dart';
import 'package:borrowbetter/src/shared/data/traduire_firebase.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DepotNotificationsFirestore implements DepotNotifications {
  new(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection('notifications');

  @override
  Stream<List<NotificationApp>> surveiller(String uid) => _collection
      .where('destinataireId', isEqualTo: uid)
      .snapshots()
      .map((instantane) {
        final liste = <NotificationApp>[];
        for (final doc in instantane.docs) {
          final notification = notificationDtoDepuisMap(doc.data())
              .versDomaine(doc.id);
          if (notification != null) liste.add(notification);
        }
        return liste..sort((a, b) => b.creeLe.compareTo(a.creeLe));
      })
      .handleError((Object erreur, StackTrace trace) {
        if (erreur is FirebaseException) {
          Error.throwWithStackTrace(traduireFirebase(erreur), trace);
        }
        Error.throwWithStackTrace(erreur, trace);
      });

  @override
  Future<void> creer(
    BrouillonNotification brouillon, {
    required String auteurId,
  }) async {
    try {
      await avecDelai(
        _collection.add({
          'destinataireId': brouillon.destinataireId,
          'auteurId': auteurId,
          'type': brouillon.type.name,
          'demandeId': brouillon.demandeId,
          'objetTitre': brouillon.objetTitre,
          'acteurNom': brouillon.acteurNom,
          'lu': false,
          'creeLe': FieldValue.serverTimestamp(),
        }),
      );
    } on FirebaseException catch (e, trace) {
      Error.throwWithStackTrace(traduireFirebase(e), trace);
    }
  }

  @override
  Future<void> marquerLue(String id) async {
    try {
      await avecDelai(_collection.doc(id).update({'lu': true}));
    } on FirebaseException catch (e, trace) {
      Error.throwWithStackTrace(traduireFirebase(e), trace);
    }
  }

  @override
  Future<void> marquerToutesLues(Iterable<String> ids) async {
    if (ids.isEmpty) return;
    try {
      final lot = _firestore.batch();
      for (final id in ids) {
        lot.update(_collection.doc(id), {'lu': true});
      }
      await avecDelai(lot.commit());
    } on FirebaseException catch (e, trace) {
      Error.throwWithStackTrace(traduireFirebase(e), trace);
    }
  }
}
