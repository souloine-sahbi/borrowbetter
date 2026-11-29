import 'package:borrowbetter/src/features/avis/data/avis_dto.dart';
import 'package:borrowbetter/src/features/avis/domain/avis.dart';
import 'package:borrowbetter/src/features/avis/domain/calcul_avis.dart';
import 'package:borrowbetter/src/features/avis/domain/depot_avis.dart';
import 'package:borrowbetter/src/shared/data/avec_delai.dart';
import 'package:borrowbetter/src/shared/data/traduire_firebase.dart';
import 'package:borrowbetter/src/shared/domain/failure.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DepotAvisFirestore implements DepotAvis {
  new(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection('reviews');

  @override
  Stream<List<Avis>> surveillerRecus(String uid) => _collection
      .where('destinataireId', isEqualTo: uid)
      .snapshots()
      .map((instantane) {
        final liste = <Avis>[];
        for (final doc in instantane.docs) {
          final avis = avisDtoDepuisMap(doc.data()).versDomaine(doc.id);
          if (avis != null) liste.add(avis);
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
  Future<Avis?> donne({
    required String demandeId,
    required String auteurId,
  }) async {
    try {
      final id = idAvis(demandeId, auteurId);
      final doc = await _collection.doc(id).get();
      final donnees = doc.data();
      return donnees == null ? null : avisDtoDepuisMap(donnees).versDomaine(id);
    } on FirebaseException catch (erreur, trace) {
      Error.throwWithStackTrace(traduireFirebase(erreur), trace);
    }
  }

  @override
  Future<void> creer(
    BrouillonAvis brouillon, {
    required String auteurId,
  }) async {
    if (!noteValide(brouillon.note)) throw const NonAutorise();
    try {
      final reference = _collection.doc(idAvis(brouillon.demandeId, auteurId));
      await avecDelai(
        _firestore.runTransaction((transaction) async {
          final existant = await transaction.get(reference);
          if (existant.exists) throw const AvisDejaDonne();
          transaction.set(reference, {
            'demandeId': brouillon.demandeId,
            'auteurId': auteurId,
            'auteurNom': brouillon.auteurNom,
            'destinataireId': brouillon.destinataireId,
            'objetTitre': brouillon.objetTitre,
            'note': brouillon.note,
            'commentaire': brouillon.commentaire.trim(),
            'creeLe': FieldValue.serverTimestamp(),
          });
        }),
      );
    } on FirebaseException catch (erreur, trace) {
      Error.throwWithStackTrace(traduireFirebase(erreur), trace);
    }
  }
}
