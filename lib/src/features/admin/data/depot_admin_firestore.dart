import 'package:borrowbetter/src/features/admin/data/lignes_dto.dart';
import 'package:borrowbetter/src/features/admin/domain/depot_admin.dart';
import 'package:borrowbetter/src/features/admin/domain/lignes_admin.dart';
import 'package:borrowbetter/src/features/admin/domain/statistiques_admin.dart';
import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:borrowbetter/src/features/objets/domain/objet.dart';
import 'package:borrowbetter/src/features/profil/domain/utilisateur.dart';
import 'package:borrowbetter/src/shared/data/avec_delai.dart';
import 'package:borrowbetter/src/shared/data/traduire_firebase.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DepotAdminFirestore implements DepotAdmin {
  new(this._firestore);

  final FirebaseFirestore _firestore;

  Stream<List<T>> _surveiller<T>(
    String collection,
    String champTri,
    T Function(String id, Map<String, dynamic> donnees) lire,
  ) {
    return _firestore
        .collection(collection)
        .orderBy(champTri, descending: true)
        .limit(limiteAdmin)
        .snapshots()
        .map(
          (instantane) => [
            for (final doc in instantane.docs) lire(doc.id, doc.data()),
          ],
        )
        .handleError((Object erreur, StackTrace trace) {
          if (erreur is FirebaseException) {
            Error.throwWithStackTrace(traduireFirebase(erreur), trace);
          }
          Error.throwWithStackTrace(erreur, trace);
        });
  }

  @override
  Future<bool> estAdmin(String uid) async {
    try {
      final doc = await _firestore.collection('admins').doc(uid).get();
      return doc.exists;
    } on FirebaseException catch (e, trace) {
      Error.throwWithStackTrace(traduireFirebase(e), trace);
    }
  }

  @override
  Stream<List<LigneUtilisateur>> surveillerUtilisateurs() =>
      _surveiller('users', 'creeLe', ligneUtilisateurDepuisMap);

  @override
  Stream<List<LigneObjet>> surveillerObjets() =>
      _surveiller('items', 'creeLe', ligneObjetDepuisMap);

  @override
  Stream<List<LigneDemande>> surveillerDemandes() =>
      _surveiller('borrowRequests', 'createdAt', ligneDemandeDepuisMap);

  @override
  Stream<List<LigneSignalement>> surveillerSignalements() =>
      _surveiller('reports', 'creeLe', ligneSignalementDepuisMap);

  Future<int> _compter(Query<Map<String, dynamic>> requete) async =>
      (await requete.count().get()).count ?? 0;

  @override
  Future<StatistiquesAdmin> statistiques() async {
    try {
      final objets = _firestore.collection('items');
      final demandes = _firestore.collection('borrowRequests');
      const categories = CategorieObjet.values;
      const statuts = StatutDemande.values;
      final maintenant = DateTime.now();
      final mois = [
        for (var decalage = 5; decalage >= 0; decalage--)
          DateTime(maintenant.year, maintenant.month - decalage),
      ];
      final comptes = await Future.wait<int>([
        _compter(_firestore.collection('users')),
        _compter(objets),
        _compter(
          _firestore
              .collection('reports')
              .where('statut', isEqualTo: StatutSignalement.ouvert.name),
        ),
        for (final c in categories)
          _compter(objets.where('categorie', isEqualTo: c.name)),
        for (final s in statuts)
          _compter(demandes.where('statut', isEqualTo: s.name)),
        for (final debut in mois)
          _compter(
            demandes
                .where(
                  'createdAt',
                  isGreaterThanOrEqualTo: Timestamp.fromDate(debut),
                )
                .where(
                  'createdAt',
                  isLessThan: Timestamp.fromDate(
                    DateTime(debut.year, debut.month + 1),
                  ),
                ),
          ),
      ]);
      const debutCategories = 3;
      final debutStatuts = debutCategories + categories.length;
      final debutActivite = debutStatuts + statuts.length;
      return (
        utilisateurs: comptes[0],
        objets: comptes[1],
        signalementsOuverts: comptes[2],
        activiteDemandes: [
          for (var i = 0; i < mois.length; i++)
            (mois[i], comptes[debutActivite + i]),
        ],
        parCategorie: {
          for (var i = 0; i < categories.length; i++)
            categories[i]: comptes[debutCategories + i],
        },
        parStatutDemande: {
          for (var i = 0; i < statuts.length; i++)
            statuts[i]: comptes[debutStatuts + i],
        },
      );
    } on FirebaseException catch (e, trace) {
      Error.throwWithStackTrace(traduireFirebase(e), trace);
    }
  }

  /// Modification + entrée du journal dans le même lot : l'une ne passe pas
  /// sans l'autre.
  Future<void> _modifier({
    required DocumentReference<Map<String, dynamic>> reference,
    required Map<String, Object?> champs,
    required String action,
    required String cibleType,
    required String adminId,
  }) async {
    try {
      final lot = _firestore.batch()
        ..update(reference, champs)
        ..set(_firestore.collection('adminActions').doc(), {
          'adminId': adminId,
          'action': action,
          'cibleType': cibleType,
          'cibleId': reference.id,
          'creeLe': FieldValue.serverTimestamp(),
        });
      await avecDelai(lot.commit());
    } on FirebaseException catch (e, trace) {
      Error.throwWithStackTrace(traduireFirebase(e), trace);
    }
  }

  @override
  Future<void> changerStatutUtilisateur(
    String uid,
    StatutCompte statut, {
    required String adminId,
  }) => _modifier(
    reference: _firestore.collection('users').doc(uid),
    champs: {'statut': statut.name},
    action: statut == StatutCompte.suspendu ? 'suspendre' : 'reactiver',
    cibleType: 'utilisateur',
    adminId: adminId,
  );

  @override
  Future<void> changerStatutObjet(
    String id,
    StatutObjet statut, {
    required String adminId,
  }) => _modifier(
    reference: _firestore.collection('items').doc(id),
    champs: {'statut': statut.name},
    action: statut == StatutObjet.masque ? 'masquer' : 'retablir',
    cibleType: 'objet',
    adminId: adminId,
  );

  @override
  Future<void> changerStatutSignalement(
    String id,
    StatutSignalement statut, {
    required String adminId,
  }) => _modifier(
    reference: _firestore.collection('reports').doc(id),
    champs: {'statut': statut.name},
    action: statut == StatutSignalement.traite ? 'traiter' : 'rouvrir',
    cibleType: 'signalement',
    adminId: adminId,
  );
}
