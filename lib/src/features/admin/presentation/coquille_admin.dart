import 'package:borrowbetter/src/features/admin/presentation/admin_providers.dart';
import 'package:borrowbetter/src/features/admin/presentation/chemins_admin.dart';
import 'package:borrowbetter/src/features/auth/data/depot_auth.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/presentation/message_pour.dart';
import 'package:borrowbetter/src/shared/theme/couleurs_marque.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Largeur à partir de laquelle le menu devient permanent. Remplace-la par
/// `Rupture.etendu` si cette constante existe dans le thème.
const largeurMenuPermanent = 840.0;

typedef _Destination = ({String chemin, IconData icone, String libelle});

class CoquilleAdmin extends ConsumerWidget {
  const new({required this.chemin, required this.enfant, super.key});

  final String chemin;
  final Widget enfant;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textes = AppLocalizations.of(context);
    final messager = ScaffoldMessenger.of(context);

    // Un seul endroit pour le retour des actions de modération.
    ref.listen(actionsAdminProvider, (avant, apres) {
      if (apres case AsyncError(:final error)) {
        messager.showSnackBar(
          SnackBar(content: Text(messagePour(textes, error))),
        );
      } else if ((avant?.isLoading ?? false) && apres is AsyncData) {
        messager.showSnackBar(SnackBar(content: Text(textes.adminActionFaite)));
      }
    });

    final destinations = <_Destination>[
      (
        chemin: CheminsAdmin.tableau,
        icone: Icons.dashboard_outlined,
        libelle: textes.adminMenuTableau,
      ),
      (
        chemin: CheminsAdmin.utilisateurs,
        icone: Icons.people_outline,
        libelle: textes.adminMenuUtilisateurs,
      ),
      (
        chemin: CheminsAdmin.objets,
        icone: Icons.inventory_2_outlined,
        libelle: textes.adminMenuObjets,
      ),
      (
        chemin: CheminsAdmin.demandes,
        icone: Icons.swap_horiz,
        libelle: textes.adminMenuDemandes,
      ),
      (
        chemin: CheminsAdmin.signalements,
        icone: Icons.flag_outlined,
        libelle: textes.adminMenuSignalements,
      ),
      (
        chemin: CheminsAdmin.rapports,
        icone: Icons.bar_chart,
        libelle: textes.adminMenuRapports,
      ),
    ];
    final trouve = destinations.indexWhere((d) => d.chemin == chemin);
    final index = trouve < 0 ? 0 : trouve;
    final deconnexion = ref.read(depotAuthProvider).deconnexion;

    if (MediaQuery.sizeOf(context).width >= largeurMenuPermanent) {
      return Scaffold(
        backgroundColor: const Color(0xFFF8F3F1),
        body: Row(
          children: [
            SizedBox(
              width: 248,
              child: _MenuLateralAdmin(
                destinations: destinations,
                index: index,
                deconnexion: deconnexion,
                libelleDeconnexion: textes.authDeconnexion,
                ouvrir: (destination) => context.go(destination.chemin),
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  Container(
                    height: 66,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      border: Border(
                        bottom: BorderSide(color: Color(0xFFEDE4E1)),
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    alignment: Alignment.centerLeft,
                    child: Text.rich(
                      TextSpan(
                        style: Theme.of(context).textTheme.titleMedium,
                        children: [
                          TextSpan(
                            text: textes.adminConnexionTitre,
                            style: const TextStyle(
                              color: CouleursMarque.prune,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const TextSpan(
                            text: '  —  ',
                            style: TextStyle(color: CouleursMarque.mauve),
                          ),
                          TextSpan(
                            text: destinations[index].libelle,
                            style: const TextStyle(
                              color: CouleursMarque.texte,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(child: enfant),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8F3F1),
      appBar: AppBar(
        title: Text(destinations[index].libelle),
        backgroundColor: CouleursMarque.creme,
      ),
      drawer: Drawer(
        backgroundColor: CouleursMarque.prune,
        child: SafeArea(
          child: Column(
            children: [
              const _EnteteMarqueAdmin(),
              for (var i = 0; i < destinations.length; i++)
                ListTile(
                  leading: Icon(
                    destinations[i].icone,
                    color: i == index ? CouleursMarque.corail : Colors.white70,
                  ),
                  title: Text(
                    destinations[i].libelle,
                    style: TextStyle(
                      color: i == index ? Colors.white : Colors.white70,
                      fontWeight: i == index ? FontWeight.w700 : null,
                    ),
                  ),
                  selected: i == index,
                  selectedTileColor: CouleursMarque.mauve.withValues(
                    alpha: 0.4,
                  ),
                  onTap: () {
                    Navigator.of(context).pop();
                    context.go(destinations[i].chemin);
                  },
                ),
              const Spacer(),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.white70),
                title: Text(
                  textes.authDeconnexion,
                  style: const TextStyle(color: Colors.white70),
                ),
                onTap: deconnexion,
              ),
            ],
          ),
        ),
      ),
      body: enfant,
    );
  }
}

class _EnteteMarqueAdmin extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
    child: Row(
      children: [
        Image.asset('assets/images/logo_icone.png', width: 44, height: 44),
        const SizedBox(width: 12),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'BorrowBetter',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 17,
              ),
            ),
            Text(
              'Admin',
              style: TextStyle(color: CouleursMarque.peche, fontSize: 12),
            ),
          ],
        ),
      ],
    ),
  );
}

class _MenuLateralAdmin extends StatelessWidget {
  const new({
    required this.destinations,
    required this.index,
    required this.deconnexion,
    required this.libelleDeconnexion,
    required this.ouvrir,
  });

  final List<_Destination> destinations;
  final int index;
  final VoidCallback deconnexion;
  final String libelleDeconnexion;
  final ValueChanged<_Destination> ouvrir;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: CouleursMarque.prune,
    child: SafeArea(
      child: Column(
        children: [
          const _EnteteMarqueAdmin(),
          const Divider(
            color: Colors.white24,
            height: 1,
            indent: 18,
            endIndent: 18,
          ),
          const SizedBox(height: 18),
          for (var i = 0; i < destinations.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
              child: ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                selected: i == index,
                selectedTileColor: CouleursMarque.mauve.withValues(alpha: 0.45),
                leading: Icon(
                  destinations[i].icone,
                  color: i == index ? CouleursMarque.corail : Colors.white70,
                ),
                title: Text(
                  destinations[i].libelle,
                  style: TextStyle(
                    color: i == index ? Colors.white : Colors.white70,
                    fontWeight: i == index ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
                onTap: () => ouvrir(destinations[i]),
              ),
            ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(12),
            child: ListTile(
              leading: const Icon(Icons.logout, color: Colors.white70),
              title: Text(
                libelleDeconnexion,
                style: const TextStyle(color: Colors.white70),
              ),
              onTap: deconnexion,
            ),
          ),
        ],
      ),
    ),
  );
}
