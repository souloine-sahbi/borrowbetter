import 'package:borrowbetter/src/features/admin/domain/lignes_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/admin_providers.dart';
import 'package:borrowbetter/src/features/admin/presentation/libelles_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/vue_liste_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/widgets_admin.dart';
import 'package:borrowbetter/src/features/objets/domain/objet.dart';
import 'package:borrowbetter/src/features/signalement/domain/signalement.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class EcranSignalementsAdmin extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textes = AppLocalizations.of(context);
    final format = DateFormat.yMMMd(
      Localizations.localeOf(context).languageCode,
    );
    final actions = ref.read(actionsAdminProvider.notifier);
    return VueListeAdmin<LigneSignalement>(
      donnees: ref.watch(signalementsAdminProvider),
      onReessayer: () => ref.invalidate(signalementsAdminProvider),
      texteRecherche: (s) => '${s.description} ${s.cibleId}',
      filtres: [
        FiltreAdmin<LigneSignalement>(
          libelle: textes.adminColStatut,
          options: {
            for (final s in StatutSignalement.values)
              s.name: libelleStatutSignalement(textes, s),
          },
          valeurDe: (s) => s.statut.name,
        ),
        FiltreAdmin<LigneSignalement>(
          libelle: textes.adminColCible,
          options: {
            for (final c in CibleSignalement.values)
              c.name: libelleCible(textes, c),
          },
          valeurDe: (s) => s.cible.name,
        ),
      ],
      colonnes: [
        DataColumn(label: Text(textes.adminColCible)),
        DataColumn(label: Text(textes.signalementMotif)),
        DataColumn(label: Text(textes.signalementDescription)),
        DataColumn(label: Text(textes.adminColStatut)),
        DataColumn(label: Text(textes.adminColDate)),
        DataColumn(label: Text(textes.adminColActions)),
      ],
      ligne: (s) {
        final traite = s.statut == StatutSignalement.traite;
        return DataRow(
          cells: [
            DataCell(
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(libelleCible(textes, s.cible)),
                  SelectableText(
                    s.cibleId,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            DataCell(Text(libelleMotif(textes, s.motif))),
            DataCell(
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 320),
                child: Tooltip(
                  message: s.description,
                  child: Text(
                    s.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
            DataCell(
              PastilleStatutAdmin(
                libelle: libelleStatutSignalement(textes, s.statut),
                statut: s.statut.name,
              ),
            ),
            DataCell(Text(format.format(s.creeLe))),
            DataCell(
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextButton(
                    onPressed: () async {
                      if (!await confirmerAction(context)) return;
                      await actions.statutSignalement(
                        s.id,
                        traite
                            ? StatutSignalement.ouvert
                            : StatutSignalement.traite,
                      );
                    },
                    child: Text(
                      traite ? textes.adminRouvrir : textes.adminMarquerTraite,
                    ),
                  ),
                  // Raccourci de modération : masquer l'objet signalé.
                  if (s.cible == CibleSignalement.objet)
                    TextButton(
                      onPressed: () async {
                        if (!await confirmerAction(context)) return;
                        await actions.statutObjet(
                          s.cibleId,
                          StatutObjet.masque,
                        );
                      },
                      child: Text(textes.adminMasquer),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
