import 'package:borrowbetter/src/features/admin/domain/lignes_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/admin_providers.dart';
import 'package:borrowbetter/src/features/admin/presentation/vue_liste_admin.dart';
import 'package:borrowbetter/src/features/admin/presentation/widgets_admin.dart';
import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:borrowbetter/src/features/demandes/presentation/libelles_demande.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

/// Consultation seule : l'administrateur ne modifie pas les demandes.
class EcranDemandesAdmin extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textes = AppLocalizations.of(context);
    final format = DateFormat.yMMMd(
      Localizations.localeOf(context).languageCode,
    );
    return VueListeAdmin<LigneDemande>(
      donnees: ref.watch(demandesAdminProvider),
      onReessayer: () => ref.invalidate(demandesAdminProvider),
      texteRecherche: (d) => '${d.objetTitre} ${d.emprunteurNom}',
      filtres: [
        FiltreAdmin<LigneDemande>(
          libelle: textes.adminColStatut,
          options: {
            for (final s in StatutDemande.values)
              s.name: libelleStatutDemande(textes, s),
          },
          valeurDe: (d) => d.statut.name,
        ),
      ],
      colonnes: [
        DataColumn(label: Text(textes.demandeObjet)),
        DataColumn(label: Text(textes.demandeEmprunteur)),
        DataColumn(label: Text(textes.demandeDates)),
        DataColumn(label: Text(textes.adminColStatut)),
      ],
      ligne: (d) => DataRow(
        cells: [
          DataCell(Text(d.objetTitre)),
          DataCell(Text(d.emprunteurNom)),
          DataCell(
            Text(
              textes.demandePeriodeResume(
                format.format(d.dateDebut),
                format.format(d.dateRetourPrevue),
              ),
            ),
          ),
          DataCell(
            PastilleStatutAdmin(
              libelle: libelleStatutDemande(textes, d.statut),
              statut: d.statut.name,
            ),
          ),
        ],
      ),
    );
  }
}
