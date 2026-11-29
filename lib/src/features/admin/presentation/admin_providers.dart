import 'package:borrowbetter/src/features/admin/data/depot_admin_firestore.dart';
import 'package:borrowbetter/src/features/admin/domain/depot_admin.dart';
import 'package:borrowbetter/src/features/admin/domain/lignes_admin.dart';
import 'package:borrowbetter/src/features/admin/domain/statistiques_admin.dart';
import 'package:borrowbetter/src/features/auth/data/depot_auth.dart';
import 'package:borrowbetter/src/features/objets/domain/objet.dart';
import 'package:borrowbetter/src/features/profil/domain/utilisateur.dart';
import 'package:borrowbetter/src/shared/domain/failure.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final depotAdminProvider = Provider<DepotAdmin>(
  (ref) => DepotAdminFirestore(FirebaseFirestore.instance),
);

/// Le rôle vient du document `admins/{uid}` (écrit à la main dans la
/// console), jamais d'un champ modifiable par l'application.
final estAdminProvider = FutureProvider<bool>((ref) {
  final compte = ref.watch(etatAuthProvider).value;
  if (compte == null) return false;
  return ref.watch(depotAdminProvider).estAdmin(compte.uid);
});

bool _estAdmin(Ref ref) => ref.watch(estAdminProvider).value ?? false;

// Les flux ne s'ouvrent que pour un administrateur confirmé : les règles
// Firestore les refuseraient sinon.
final utilisateursAdminProvider = StreamProvider<List<LigneUtilisateur>>(
  (ref) => _estAdmin(ref)
      ? ref.watch(depotAdminProvider).surveillerUtilisateurs()
      : const Stream<List<LigneUtilisateur>>.empty(),
);

final objetsAdminProvider = StreamProvider<List<LigneObjet>>(
  (ref) => _estAdmin(ref)
      ? ref.watch(depotAdminProvider).surveillerObjets()
      : const Stream<List<LigneObjet>>.empty(),
);

final demandesAdminProvider = StreamProvider<List<LigneDemande>>(
  (ref) => _estAdmin(ref)
      ? ref.watch(depotAdminProvider).surveillerDemandes()
      : const Stream<List<LigneDemande>>.empty(),
);

final signalementsAdminProvider = StreamProvider<List<LigneSignalement>>(
  (ref) => _estAdmin(ref)
      ? ref.watch(depotAdminProvider).surveillerSignalements()
      : const Stream<List<LigneSignalement>>.empty(),
);

// Riverpod 3 does not expose the concrete auto-dispose provider type.
// ignore: specify_nonobvious_property_types
final statistiquesAdminProvider = FutureProvider.autoDispose<StatistiquesAdmin>(
  (ref) {
    if (!_estAdmin(ref)) return Future.error(const NonAutorise());
    return ref.watch(depotAdminProvider).statistiques();
  },
);

class ActionsAdmin extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> _executer(
    Future<void> Function(DepotAdmin depot, String adminId) action,
  ) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final compte = ref.read(etatAuthProvider).value;
      if (compte == null || ref.read(estAdminProvider).value != true) {
        throw const NonAutorise();
      }
      await action(ref.read(depotAdminProvider), compte.uid);
    });
  }

  Future<void> statutUtilisateur(String uid, StatutCompte statut) => _executer(
    (depot, admin) =>
        depot.changerStatutUtilisateur(uid, statut, adminId: admin),
  );

  Future<void> statutObjet(String id, StatutObjet statut) => _executer(
    (depot, admin) => depot.changerStatutObjet(id, statut, adminId: admin),
  );

  Future<void> statutSignalement(String id, StatutSignalement statut) =>
      _executer(
        (depot, admin) =>
            depot.changerStatutSignalement(id, statut, adminId: admin),
      );
}

final actionsAdminProvider = AsyncNotifierProvider<ActionsAdmin, void>(
  ActionsAdmin.new,
);
