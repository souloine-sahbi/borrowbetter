import 'package:borrowbetter/src/features/admin/presentation/admin_providers.dart';
import 'package:borrowbetter/src/features/demandes/presentation/libelles_demande.dart';
import 'package:borrowbetter/src/features/objets/presentation/libelles_objet.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/presentation/message_pour.dart';
import 'package:borrowbetter/src/shared/theme/couleurs_marque.dart';
import 'package:borrowbetter/src/shared/theme/dimensions.dart';
import 'package:borrowbetter/src/shared/widgets/centre_chargement.dart';
import 'package:borrowbetter/src/shared/widgets/erreur_vue.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EcranRapportsAdmin extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textes = AppLocalizations.of(context);
    final stats = ref.watch(statistiquesAdminProvider);
    return stats.when(
      loading: () => const CentreChargement(),
      error: (erreur, trace) => ErreurVue(
        message: messagePour(textes, erreur),
        libelleReessayer: textes.actionReessayer,
        onReessayer: () => ref.invalidate(statistiquesAdminProvider),
      ),
      data: (s) => LayoutBuilder(
        builder: (context, contraintes) {
          final largeurContenu = contraintes.maxWidth - Espacements.xl * 2;
          final largeurCarte = largeurContenu >= 900
              ? (largeurContenu - Espacements.l) / 2
              : largeurContenu;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(Espacements.xl),
            child: Wrap(
              spacing: Espacements.l,
              runSpacing: Espacements.l,
              children: [
                _Barres(
                  largeur: largeurCarte,
                  titre: textes.adminRapportCategories,
                  lignes: [
                    for (final e in s.parCategorie.entries)
                      (libelleCategorie(textes, e.key), e.value),
                  ],
                ),
                _Barres(
                  largeur: largeurCarte,
                  titre: textes.adminRapportDemandes,
                  lignes: [
                    for (final e in s.parStatutDemande.entries)
                      (libelleStatutDemande(textes, e.key), e.value),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Barres extends StatelessWidget {
  const new({required this.largeur, required this.titre, required this.lignes});

  final double largeur;
  final String titre;
  final List<(String, int)> lignes;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final maximum = lignes.fold<int>(1, (m, l) => l.$2 > m ? l.$2 : m);
    return SizedBox(
      width: largeur,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titre,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: Espacements.m),
          Card(
            color: Colors.white,
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Rayons.l),
              side: BorderSide(
                color: CouleursMarque.prune.withValues(alpha: 0.08),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(Espacements.l),
              child: Column(
                children: [
                  for (var i = 0; i < lignes.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: Espacements.m),
                      child: Row(
                        children: [
                          SizedBox(width: 130, child: Text(lignes[i].$1)),
                          Expanded(
                            child: LinearProgressIndicator(
                              value: lignes[i].$2 / maximum,
                              minHeight: 11,
                              color: const [
                                CouleursMarque.prune,
                                CouleursMarque.corail,
                                CouleursMarque.mauve,
                              ][i % 3],
                              backgroundColor: CouleursMarque.creme,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          SizedBox(
                            width: 44,
                            child: Text(
                              '${lignes[i].$2}',
                              textAlign: TextAlign.end,
                              style: theme.textTheme.labelMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
