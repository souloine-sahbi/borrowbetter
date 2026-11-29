import 'package:borrowbetter/src/features/admin/presentation/chemins_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/coquille_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/ecran_connexion_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/ecran_demandes_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/ecran_objets_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/ecran_rapports_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/ecran_signalements_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/ecran_tableau_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/ecran_utilisateurs_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/garde_admin.dart';
import 'package:borrowbetter/src/features/auth/data/depot_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final routeurAdminProvider = Provider<GoRouter>((ref) {
  final rafraichir = ValueNotifier<int>(0);
  ref
    ..onDispose(rafraichir.dispose)
    ..listen(etatAuthProvider, (_, _) => rafraichir.value++);

  return GoRouter(
    initialLocation: CheminsAdmin.tableau,
    refreshListenable: rafraichir,
    redirect: (context, state) {
      final connecte = ref.read(depotAuthProvider).utilisateur != null;
      final surConnexion = state.matchedLocation == CheminsAdmin.connexion;
      if (!connecte && !surConnexion) return CheminsAdmin.connexion;
      if (connecte && surConnexion) return CheminsAdmin.tableau;
      return null;
    },
    routes: [
      GoRoute(
        path: CheminsAdmin.connexion,
        builder: (context, state) => const EcranConnexionAdmin(),
      ),
      ShellRoute(
        builder: (context, state, enfant) => GardeAdmin(
          enfant: CoquilleAdmin(chemin: state.matchedLocation, enfant: enfant),
        ),
        routes: [
          GoRoute(
            path: CheminsAdmin.tableau,
            builder: (context, state) => const EcranTableauAdmin(),
          ),
          GoRoute(
            path: CheminsAdmin.utilisateurs,
            builder: (context, state) => const EcranUtilisateursAdmin(),
          ),
          GoRoute(
            path: CheminsAdmin.objets,
            builder: (context, state) => const EcranObjetsAdmin(),
          ),
          GoRoute(
            path: CheminsAdmin.demandes,
            builder: (context, state) => const EcranDemandesAdmin(),
          ),
          GoRoute(
            path: CheminsAdmin.signalements,
            builder: (context, state) => const EcranSignalementsAdmin(),
          ),
          GoRoute(
            path: CheminsAdmin.rapports,
            builder: (context, state) => const EcranRapportsAdmin(),
          ),
        ],
      ),
    ],
  );
});
