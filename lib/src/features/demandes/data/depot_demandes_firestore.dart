import 'package:borrowbetter/src/features/demandes/data/demande_dto.dart';
import 'package:borrowbetter/src/features/demandes/domain/dates_demande.dart';
import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/demandes/domain/depot_demandes.dart';
import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:borrowbetter/src/features/objets/domain/adresse_privee.dart';
import 'package:borrowbetter/src/shared/data/avec_delai.dart';
import 'package:borrowbetter/src/shared/data/traduire_firebase.dart';
import 'package:borrowbetter/src/shared/domain/failure.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DepotDemandesFirestore implements DepotDemandes {
  new(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _demandes =>
      _firestore.collection('borrowRequests');

  Demande _versDemande(String id, Map<String, dynamic> donnees) =>
      demandeDtoDepuisMap(donnees).versDomaine(id);

  Stream<List<Demande>> _surveiller(Query<Map<String, dynamic>> requete) =>
      requete
          .snapshots()
          .map(
            (instantane) => [
              for (final doc in instantane.docs)
                _versDemande(doc.id, doc.data()),
            ]..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
          )
          .handleError((Object erreur, StackTrace trace) {
            if (erreur is FirebaseException) {
              Error.throwWithStackTrace(traduireFirebase(erreur), trace);
            }
            Error.throwWithStackTrace(erreur, trace);
          });

  @override
  Stream<List<Demande>> surveillerEmprunts(String uid) =>
      _surveiller(_demandes.where('emprunteurId', isEqualTo: uid));

  @override
  Stream<List<Demande>> surveillerRecues(String uid) =>
      _surveiller(_demandes.where('proprietaireId', isEqualTo: uid));

  @override
  Future<Demande?> parId(String id) async {
    try {
      final doc = await _demandes.doc(id).get();
      final donnees = doc.data();
      return donnees == null ? null : _versDemande(doc.id, donnees);
    } on FirebaseException catch (e, trace) {
      Error.throwWithStackTrace(traduireFirebase(e), trace);
    }
  }

  @override
  Future<String> creer(
    BrouillonDemande brouillon, {
    required String emprunteurId,
  }) async {
    if (validerDates(
          debut: brouillon.dateDebut,
          retour: brouillon.dateRetourPrevue,
          aujourdhui: DateTime.now(),
        ) !=
        null) {
      throw const DatesInvalides();
    }
    try {
      final reference = _demandes.doc();
      await avecDelai(
        reference.set({
          'objetId': brouillon.objetId,
          'objetTitre': brouillon.objetTitre,
          'proprietaireId': brouillon.proprietaireId,
          'emprunteurId': emprunteurId,
          'emprunteurNom': brouillon.emprunteurNom,
          'dateDebut': Timestamp.fromDate(jourSeul(brouillon.dateDebut)),
          'dateRetourPrevue': Timestamp.fromDate(
            jourSeul(brouillon.dateRetourPrevue),
          ),
          'message': brouillon.message.trim(),
          'statut': StatutDemande.enAttente.name,
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        }),
      );
      return reference.id;
    } on FirebaseException catch (e, trace) {
      Error.throwWithStackTrace(traduireFirebase(e), trace);
    }
  }

  @override
  Future<void> changerStatut(
    String id,
    StatutDemande vers, {
    required RoleDemande role,
  }) async {
    try {
      final reference = _demandes.doc(id);
      await avecDelai(
        _firestore.runTransaction((transaction) async {
          final doc = await transaction.get(reference);
          final donnees = doc.data();
          if (donnees == null) throw const Introuvable();
          final actuel = _versDemande(id, donnees).statut;
          if (!transitionAutorisee(de: actuel, vers: vers, role: role)) {
            throw const NonAutorise();
          }
          transaction.update(reference, {
            'statut': vers.name,
            'updatedAt': FieldValue.serverTimestamp(),
          });
        }),
      );
    } on FirebaseException catch (e, trace) {
      Error.throwWithStackTrace(traduireFirebase(e), trace);
    }
  }

  @override
  Future<void> accepter(
    Demande demande, {
    required AdressePrivee? adresse,
  }) async {
    try {
      final existantes = await _demandes
          .where('proprietaireId', isEqualTo: demande.proprietaireId)
          .where('objetId', isEqualTo: demande.objetId)
          .where(
            'statut',
            whereIn: [StatutDemande.acceptee.name, StatutDemande.enCours.name],
          )
          .get();
      final bloquantes = [
        for (final doc in existantes.docs) _versDemande(doc.id, doc.data()),
      ];
      if (chevaucheUneAutre(demande, bloquantes)) {
        throw const ConflitDeDisponibilite();
      }

      final reference = _demandes.doc(demande.id);
      await avecDelai(
        _firestore.runTransaction((transaction) async {
          final doc = await transaction.get(reference);
          final donnees = doc.data();
          if (donnees == null) throw const Introuvable();
          final actuel = _versDemande(demande.id, donnees).statut;
          if (!transitionAutorisee(
            de: actuel,
            vers: StatutDemande.acceptee,
            role: RoleDemande.proprietaire,
          )) {
            throw const NonAutorise();
          }
          transaction.update(reference, {
            'statut': StatutDemande.acceptee.name,
            'updatedAt': FieldValue.serverTimestamp(),
            if (adresse != null)
              'adresseRemise': {'cite': adresse.cite, 'rue': adresse.rue},
          });
        }),
      );
    } on FirebaseException catch (e, trace) {
      Error.throwWithStackTrace(traduireFirebase(e), trace);
    }
  }
}
