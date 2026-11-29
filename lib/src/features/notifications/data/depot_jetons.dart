import 'package:borrowbetter/src/shared/data/traduire_firebase.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DepotJetons {
  new(this._firestore);

  final FirebaseFirestore _firestore;

  Future<void> enregistrer(String uid, String jeton) async {
    try {
      await _firestore.collection('users').doc(uid).update({'fcmToken': jeton});
    } on FirebaseException catch (e, trace) {
      Error.throwWithStackTrace(traduireFirebase(e), trace);
    }
  }
}
