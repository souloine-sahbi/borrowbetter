import 'package:borrowbetter/src/features/demandes/domain/filtre_demandes.dart';
import 'package:borrowbetter/src/features/demandes/presentation/demandes_providers.dart';
import 'package:borrowbetter/src/features/demandes/presentation/liste_demandes.dart';
import 'package:borrowbetter/src/features/notifications/presentation/bouton_notifications.dart';
import 'package:borrowbetter/src/routing/bouton_menu.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/theme/couleurs_marque.dart';
import 'package:borrowbetter/src/shared/theme/dimensions.dart';
import 'package:flutter/material.dart';

class EcranDemandes extends StatefulWidget {
  const new({this.ongletInitial = 0, super.key});

  final int ongletInitial;

  @override
  State<EcranDemandes> createState() => _EtatEcranDemandes();
}

class _EtatEcranDemandes extends State<EcranDemandes> {
  PeriodeDemandes _periode = PeriodeDemandes.actives;

  @override
  Widget build(BuildContext context) {
    final textes = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final actives = _periode == PeriodeDemandes.actives;
    return DefaultTabController(
      length: 2,
      initialIndex: widget.ongletInitial,
      child: Scaffold(
        appBar: AppBar(
          title: Text(textes.barreDemandes),
          leading: const BoutonMenu(),
          actions: const [BoutonNotifications()],
          bottom: TabBar(
            indicatorColor: theme.colorScheme.primary,
            indicatorWeight: 3,
            labelColor: theme.colorScheme.primary,
            unselectedLabelColor: theme.colorScheme.onSurfaceVariant,
            tabs: [
              Tab(text: textes.profilMesEmprunts),
              Tab(text: textes.demandesRecues),
            ],
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                Espacements.l,
                Espacements.m,
                Espacements.l,
                0,
              ),
              child: SegmentedButton<PeriodeDemandes>(
                showSelectedIcon: false,
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) {
                      return theme.colorScheme.primary;
                    }
                    return theme.brightness == Brightness.light
                        ? Color.lerp(
                            CouleursMarque.peche,
                            CouleursMarque.creme,
                            0.4,
                          )
                        : theme.colorScheme.surfaceContainerHighest;
                  }),
                  foregroundColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) {
                      return theme.colorScheme.onPrimary;
                    }
                    return theme.brightness == Brightness.light
                        ? CouleursMarque.prune
                        : theme.colorScheme.onSurface;
                  }),
                  side: WidgetStateProperty.resolveWith((states) {
                    final selected = states.contains(WidgetState.selected);
                    return BorderSide(
                      color: selected
                          ? theme.colorScheme.primary
                          : theme.colorScheme.outlineVariant,
                    );
                  }),
                ),
                segments: [
                  ButtonSegment(
                    value: PeriodeDemandes.actives,
                    label: Text(textes.demandesActifs),
                  ),
                  ButtonSegment(
                    value: PeriodeDemandes.historique,
                    label: Text(textes.demandesHistorique),
                  ),
                ],
                selected: {_periode},
                onSelectionChanged: (choix) =>
                    setState(() => _periode = choix.first),
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  ListeDemandes(
                    source: demandesEmpruntsProvider,
                    periode: _periode,
                    messageVide: actives
                        ? textes.demandesVideEmpruntsActifs
                        : textes.demandesVideEmpruntsHistorique,
                  ),
                  ListeDemandes(
                    source: demandesRecuesProvider,
                    periode: _periode,
                    afficherEmprunteur: true,
                    messageVide: actives
                        ? textes.demandesVideRecuesActives
                        : textes.demandesVideRecuesHistorique,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
