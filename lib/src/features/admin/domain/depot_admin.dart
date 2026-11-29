import 'package:borrowbetter/src/features/admin/domain/lignes_admin.dart';
import 'package:borrowbetter/src/features/admin/domain/statistiques_admin.dart';
import 'package:borrowbetter/src/features/objets/domain/objet.dart';
import 'package:borrowbetter/src/features/profil/domain/utilisateur.dart';

/// Nombre maximal de lignes chargées par tableau.
const limiteAdmin = 200;

abstract interface class DepotAdmin {
  /// Vrai si le document `admins/{uid}` existe.
  Future<bool> estAdmin(String uid);

  Stream<List<LigneUtilisateur>> surveillerUtilisateurs();
  Stream<List<LigneObjet>> surveillerObjets();
  Stream<List<LigneDemande>> surveillerDemandes();
  Stream<List<LigneSignalement>> surveillerSignalements();

  Future<StatistiquesAdmin> statistiques();

  /// Chaque changement est écrit dans `adminActions` dans le même lot.
  Future<void> changerStatutUtilisateur(
    String uid,
    StatutCompte statut, {
    required String adminId,
  });

  Future<void> changerStatutObjet(
    String id,
    StatutObjet statut, {
    required String adminId,
  });

  Future<void> changerStatutSignalement(
    String id,
    StatutSignalement statut, {
    required String adminId,
  });
}
