import 'package:borrowbetter/src/features/admin/domain/lignes_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/admin_providers.dart';
import 'package:borrowbetter/src/features/admin/presentation/libelles_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/vue_liste_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/widgets_admin.dart';
import 'package:borrowbetter/src/features/objets/domain/objet.dart';
import 'package:borrowbetter/src/features/objets/presentation/libelles_objet.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class EcranObjetsAdmin extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textes = AppLocalizations.of(context);
    final format = DateFormat.yMMMd(
      Localizations.localeOf(context).languageCode,
    );
    return VueListeAdmin<LigneObjet>(
      donnees: ref.watch(objetsAdminProvider),
      onReessayer: () => ref.invalidate(objetsAdminProvider),
      texteRecherche: (o) => '${o.titre} ${o.proprietaireNom}',
      filtres: [
        FiltreAdmin<LigneObjet>(
          libelle: textes.adminColStatut,
          options: {
            for (final s in StatutObjet.values)
              s.name: libelleStatutObjet(textes, s),
          },
          valeurDe: (o) => o.statut.name,
        ),
        FiltreAdmin<LigneObjet>(
          libelle: textes.objetCategorie,
          options: {
            for (final c in CategorieObjet.values)
              c.name: libelleCategorie(textes, c),
          },
          valeurDe: (o) => o.categorie.name,
        ),
      ],
      colonnes: [
        DataColumn(label: Text(textes.objetTitre)),
        DataColumn(label: Text(textes.objetProprietaire)),
        DataColumn(label: Text(textes.objetCategorie)),
        DataColumn(label: Text(textes.adminColStatut)),
        DataColumn(label: Text(textes.adminColDate)),
        DataColumn(label: Text(textes.adminColActions)),
      ],
      ligne: (o) {
        final masque = o.statut == StatutObjet.masque;
        return DataRow(
          cells: [
            DataCell(
              Row(
                children: [
                  VignetteAdmin(url: o.imageUrl),
                  const SizedBox(width: 10),
                  Text(o.titre),
                ],
              ),
            ),
            DataCell(Text(o.proprietaireNom)),
            DataCell(Text(libelleCategorie(textes, o.categorie))),
            DataCell(
              PastilleStatutAdmin(
                libelle: libelleStatutObjet(textes, o.statut),
                statut: o.statut.name,
              ),
            ),
            DataCell(Text(format.format(o.creeLe))),
            DataCell(
              TextButton(
                onPressed: () async {
                  if (!await confirmerAction(context)) return;
                  await ref
                      .read(actionsAdminProvider.notifier)
                      .statutObjet(
                        o.id,
                        masque ? StatutObjet.disponible : StatutObjet.masque,
                      );
                },
                child: Text(
                  masque ? textes.adminRetablir : textes.adminMasquer,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
