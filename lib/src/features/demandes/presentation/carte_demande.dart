import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/demandes/presentation/libelles_demande.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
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
    final couleur = theme.colorScheme.onSurfaceVariant;
    final format = DateFormat.yMMMd(
      Localizations.localeOf(context).languageCode,
    );
    final periode = textes.demandePeriodeResume(
      format.format(demande.dateDebut),
      format.format(demande.dateRetourPrevue),
    );
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Espacements.m),
        child: Padding(
          padding: const EdgeInsets.all(Espacements.m),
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
                  Icon(Icons.date_range_outlined, size: 16, color: couleur),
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
              if (afficherEmprunteur && demande.emprunteurNom.isNotEmpty) ...[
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
      ),
    );
  }
}
