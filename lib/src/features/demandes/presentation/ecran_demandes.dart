import 'package:borrowbetter/src/features/demandes/domain/filtre_demandes.dart';
import 'package:borrowbetter/src/features/demandes/presentation/demandes_providers.dart';
import 'package:borrowbetter/src/features/demandes/presentation/liste_demandes.dart';
import 'package:borrowbetter/src/features/notifications/presentation/bouton_notifications.dart';
import 'package:borrowbetter/src/routing/bouton_menu.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/theme/dimensions.dart';
import 'package:flutter/material.dart';

class EcranDemandes extends StatefulWidget {
  const new({super.key});

  @override
  State<EcranDemandes> createState() => _EtatEcranDemandes();
}

class _EtatEcranDemandes extends State<EcranDemandes> {
  PeriodeDemandes _periode = PeriodeDemandes.actives;

  @override
  Widget build(BuildContext context) {
    final textes = AppLocalizations.of(context);
    final actives = _periode == PeriodeDemandes.actives;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(textes.barreDemandes),
          leading: const BoutonMenu(),
          actions: const [BoutonNotifications()],
          bottom: TabBar(
            tabs: [
              Tab(text: textes.profilMesEmprunts),
              Tab(text: textes.profilMesObjets),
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
