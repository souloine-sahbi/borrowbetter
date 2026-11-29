import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:borrowbetter/src/features/demandes/presentation/libelles_demande.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/theme/couleurs_marque.dart';
import 'package:borrowbetter/src/shared/theme/dimensions.dart';
import 'package:borrowbetter/src/shared/widgets/badge_statut.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CarteDemande extends StatelessWidget {
  const new({
    required this.demande,
    required this.onTap,
    this.afficherEmprunteur = false,
    super.key,
  });

  final Demande demande;
  final VoidCallback onTap;
  final bool afficherEmprunteur;

  @override
  Widget build(BuildContext context) {
    final textes = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final couleur = theme.colorScheme.onSurfaceVariant;
    final accent = switch (demande.statut) {
      StatutDemande.enAttente => CouleursMarque.corail,
      StatutDemande.acceptee => CouleursMarque.prune,
      StatutDemande.enCours || StatutDemande.terminee => CouleursMarque.mauve,
      StatutDemande.refusee => scheme.error,
      StatutDemande.annulee => scheme.onSurfaceVariant,
    };
    final fond = theme.brightness == Brightness.light
        ? Color.lerp(CouleursMarque.creme, CouleursMarque.peche, 0.22)!
        : scheme.surfaceContainerLow;
    final format = DateFormat.yMMMd(
      Localizations.localeOf(context).languageCode,
    );
    final periode = textes.demandePeriodeResume(
      format.format(demande.dateDebut),
      format.format(demande.dateRetourPrevue),
    );
    return Card(
      color: fond,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Espacements.m),
        side: BorderSide(color: accent.withValues(alpha: 0.3)),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Espacements.m),
        child: Padding(
          padding: const EdgeInsets.all(Espacements.m),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(Rayons.m),
                ),
                child: SizedBox.square(
                  dimension: 42,
                  child: Icon(Icons.swap_horiz, color: accent),
                ),
              ),
              const SizedBox(width: Espacements.m),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            demande.objetTitre,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: theme.brightness == Brightness.light
                                  ? CouleursMarque.prune
                                  : scheme.onSurface,
                            ),
                          ),
                        ),
                        const SizedBox(width: Espacements.s),
                        BadgeStatut(
                          statut: badgeDe(demande.statut),
                          libelle: libelleStatutDemande(textes, demande.statut),
                        ),
                      ],
                    ),
                    const SizedBox(height: Espacements.s),
                    Row(
                      children: [
                        Icon(
                          Icons.date_range_outlined,
                          size: 16,
                          color: couleur,
                        ),
                        const SizedBox(width: Espacements.s),
                        Expanded(
                          child: Text(
                            periode,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: couleur,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (afficherEmprunteur &&
                        demande.emprunteurNom.isNotEmpty) ...[
                      const SizedBox(height: Espacements.s / 2),
                      Row(
                        children: [
                          Icon(Icons.person_outline, size: 16, color: couleur),
                          const SizedBox(width: Espacements.s),
                          Expanded(
                            child: Text(
                              demande.emprunteurNom,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: couleur,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
