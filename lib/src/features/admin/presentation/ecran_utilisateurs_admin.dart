import 'package:borrowbetter/src/features/admin/domain/lignes_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/admin_providers.dart';
import 'package:borrowbetter/src/features/admin/presentation/libelles_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/vue_liste_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/widgets_admin.dart';
import 'package:borrowbetter/src/features/auth/data/depot_auth.dart';
import 'package:borrowbetter/src/features/profil/domain/utilisateur.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class EcranUtilisateursAdmin extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textes = AppLocalizations.of(context);
    final format = DateFormat.yMMMd(
      Localizations.localeOf(context).languageCode,
    );
    final moi = ref.watch(etatAuthProvider).value?.uid;
    return VueListeAdmin<LigneUtilisateur>(
      donnees: ref.watch(utilisateursAdminProvider),
      onReessayer: () => ref.invalidate(utilisateursAdminProvider),
      texteRecherche: (u) => '${u.nom} ${u.email}',
      filtres: [
        FiltreAdmin<LigneUtilisateur>(
          libelle: textes.adminColStatut,
          options: {
            for (final s in StatutCompte.values)
              s.name: libelleStatutCompte(textes, s),
          },
          valeurDe: (u) => u.statut.name,
        ),
      ],
      colonnes: [
        DataColumn(label: Text(textes.authNom)),
        DataColumn(label: Text(textes.authEmail)),
        DataColumn(label: Text(textes.adminColStatut)),
        DataColumn(label: Text(textes.adminColDate)),
        DataColumn(label: Text(textes.adminColActions)),
      ],
      ligne: (u) {
        final suspendu = u.statut == StatutCompte.suspendu;
        return DataRow(
          cells: [
            DataCell(
              Row(
                children: [
                  AvatarAdmin(nom: u.nom, photoUrl: u.photoUrl),
                  const SizedBox(width: 10),
                  Text(u.nom),
                ],
              ),
            ),
            DataCell(SelectableText(u.email)),
            DataCell(
              PastilleStatutAdmin(
                libelle: libelleStatutCompte(textes, u.statut),
                statut: u.statut.name,
              ),
            ),
            DataCell(Text(format.format(u.creeLe))),
            DataCell(
              // Un administrateur ne se suspend pas lui-même.
              TextButton(
                onPressed: u.uid == moi
                    ? null
                    : () async {
                        if (!await confirmerAction(context)) return;
                        await ref
                            .read(actionsAdminProvider.notifier)
                            .statutUtilisateur(
                              u.uid,
                              suspendu
                                  ? StatutCompte.actif
                                  : StatutCompte.suspendu,
                            );
                      },
                child: Text(
                  suspendu ? textes.adminReactiver : textes.adminSuspendre,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
