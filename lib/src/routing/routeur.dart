import 'package:borrowbetter/src/features/accueil/presentation/ecran_accueil.dart';
import 'package:borrowbetter/src/features/auth/data/depot_auth.dart';
import 'package:borrowbetter/src/features/auth/presentation/ecran_connexion.dart';
import 'package:borrowbetter/src/features/auth/presentation/ecran_inscription.dart';
import 'package:borrowbetter/src/features/avis/presentation/ecran_avis.dart';
import 'package:borrowbetter/src/features/demandes/presentation/ecran_demande.dart';
import 'package:borrowbetter/src/features/demandes/presentation/ecran_demandes.dart';
import 'package:borrowbetter/src/features/demandes/presentation/ecran_detail_demande.dart';
import 'package:borrowbetter/src/features/notifications/presentation/ecran_notifications.dart';
import 'package:borrowbetter/src/features/objets/domain/objet.dart';
import 'package:borrowbetter/src/features/objets/presentation/ecran_detail_objet.dart';
import 'package:borrowbetter/src/features/objets/presentation/ecran_mes_objets.dart';
import 'package:borrowbetter/src/features/objets/presentation/ecran_modifier_objet.dart';
import 'package:borrowbetter/src/features/objets/presentation/ecran_nouvel_objet.dart';
import 'package:borrowbetter/src/features/parametres/presentation/ecran_parametres.dart';
import 'package:borrowbetter/src/features/profil/presentation/ecran_modifier_profil.dart';
import 'package:borrowbetter/src/features/profil/presentation/ecran_profil.dart';
import 'package:borrowbetter/src/features/profil/presentation/ecran_suspendu.dart';
import 'package:borrowbetter/src/features/profil/presentation/providers/utilisateur_providers.dart';
import 'package:borrowbetter/src/features/recherche/presentation/ecran_recherche.dart';
import 'package:borrowbetter/src/features/signalement/domain/signalement.dart';
import 'package:borrowbetter/src/features/signalement/presentation/ecran_signalement.dart';
import 'package:borrowbetter/src/features/splash/presentation/ecran_splash.dart';
import 'package:borrowbetter/src/routing/chemins.dart';
import 'package:borrowbetter/src/routing/coquille_navigation.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final routeurProvider = Provider<GoRouter>((ref) {
  final rafraichir = ValueNotifier<int>(0);
  ref
    ..onDispose(rafraichir.dispose)
    ..listen(etatAuthProvider, (_, _) => rafraichir.value++)
    ..listen(compteSuspenduProvider, (_, _) => rafraichir.value++);

  return GoRouter(
    initialLocation: Chemins.splash,
    refreshListenable: rafraichir,
    redirect: (context, state) {
      final lieu = state.matchedLocation;
      if (lieu == Chemins.splash) return null;

      final connecte = ref.read(depotAuthProvider).utilisateur != null;
      final surEcranAuth =
          lieu == Chemins.connexion || lieu == Chemins.inscription;
      if (!connecte && !surEcranAuth) return Chemins.connexion;
      if (connecte && surEcranAuth) return Chemins.accueil;
      final suspendu = ref.read(compteSuspenduProvider);
      if (connecte && suspendu && lieu != Chemins.suspendu) {
        return Chemins.suspendu;
      }
      if (connecte && !suspendu && lieu == Chemins.suspendu) {
        return Chemins.accueil;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: Chemins.splash,
        builder: (context, state) => const EcranSplash(),
      ),
      GoRoute(
        path: Chemins.connexion,
        builder: (context, state) => const EcranConnexion(),
      ),
      GoRoute(
        path: Chemins.inscription,
        builder: (context, state) => const EcranInscription(),
      ),
      GoRoute(
        path: Chemins.suspendu,
        builder: (context, state) => const EcranSuspendu(),
      ),
      GoRoute(
        path: Chemins.nouvelObjet,
        builder: (context, state) => const EcranNouvelObjet(),
      ),
      GoRoute(
        path: Chemins.parametres,
        builder: (context, state) => const EcranParametres(),
      ),
      GoRoute(
        path: Chemins.modifierProfil,
        builder: (context, state) => const EcranModifierProfil(),
      ),
      GoRoute(
        path: Chemins.modifierObjet,
        builder: (context, state) =>
            EcranModifierObjet(id: state.pathParameters['id']!),
      ),
      GoRoute(
        path: Chemins.demanderObjet,
        builder: (context, state) =>
            EcranDemande(objetId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: Chemins.demande,
        builder: (context, state) =>
            EcranDetailDemande(id: state.pathParameters['id']!),
      ),
      GoRoute(
        path: Chemins.notifications,
        builder: (context, state) => const EcranNotifications(),
      ),
      GoRoute(
        path: Chemins.avis,
        builder: (context, state) =>
            EcranAvis(uid: state.pathParameters['uid']!),
      ),
      GoRoute(
        path: Chemins.objet,
        builder: (context, state) {
          // `extra` n'est qu'une optimisation : perdu sur un lien profond,
          // l'écran recharge alors l'objet à partir de l'identifiant.
          final extra = state.extra;
          return EcranDetailObjet(
            id: state.pathParameters['id']!,
            objetInitial: extra is Objet ? extra : null,
          );
        },
      ),
      GoRoute(
        path: Chemins.signalement,
        redirect: (context, state) =>
            (state.uri.queryParameters['id'] ?? '').isEmpty
            ? Chemins.accueil
            : null,
        builder: (context, state) => EcranSignalement(
          cible:
              CibleSignalement.values
                  .asNameMap()[state.uri.queryParameters['type']] ??
              CibleSignalement.objet,
          cibleId: state.uri.queryParameters['id']!,
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, coquille) =>
            CoquilleNavigation(coquille: coquille),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Chemins.accueil,
                builder: (context, state) => const EcranAccueil(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Chemins.recherche,
                builder: (context, state) => const EcranRecherche(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Chemins.demandes,
                builder: (context, state) => const EcranDemandes(),
                routes: [
                  GoRoute(
                    path: 'emprunts',
                    builder: (context, state) => const EcranDemandes(),
                  ),
                  GoRoute(
                    path: 'recues',
                    builder: (context, state) =>
                        const EcranDemandes(ongletInitial: 1),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Chemins.profil,
                builder: (context, state) => const EcranProfil(),
                routes: [
                  GoRoute(
                    path: 'objets',
                    builder: (context, state) => const EcranMesObjets(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
