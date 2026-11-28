import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:borrowbetter/src/features/objets/domain/adresse_privee.dart';
import 'package:borrowbetter/src/shared/domain/failure.dart';

abstract interface class DepotDemandes {
  /// Demandes envoyées par [uid], de la plus récente à la plus ancienne.
  Stream<List<Demande>> surveillerEmprunts(String uid);

  /// Demandes reçues pour les objets de [uid].
  Stream<List<Demande>> surveillerRecues(String uid);

  Future<Demande?> parId(String id);

  /// Crée une demande « en attente » et renvoie son identifiant.
  Future<String> creer(
    BrouillonDemande brouillon, {
    required String emprunteurId,
  });

  /// Annuler, refuser, marquer remis ou rendu. Vérifie la transition dans une
  /// transaction. Lève [NonAutorise] si elle est interdite.
  Future<void> changerStatut(
    String id,
    StatutDemande vers, {
    required RoleDemande role,
  });

  /// Accepte la demande si les dates ne croisent pas une demande active.
  Future<void> accepter(Demande demande, {required AdressePrivee? adresse});
}
