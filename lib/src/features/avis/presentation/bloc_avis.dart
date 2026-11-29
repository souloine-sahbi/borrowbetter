import 'package:borrowbetter/src/features/auth/data/depot_auth.dart';
import 'package:borrowbetter/src/features/avis/presentation/avis_providers.dart';
import 'package:borrowbetter/src/features/avis/presentation/etoiles.dart';
import 'package:borrowbetter/src/features/avis/presentation/feuille_avis.dart';
import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/theme/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BlocAvis extends ConsumerWidget {
  const new({required this.demande, super.key});

  final Demande demande;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textes = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final uid = ref.watch(etatAuthProvider).value?.uid;
    if (uid == demande.proprietaireId) {
      final avis = ref.watch(
        avisParAuteurProvider((demande.id, demande.emprunteurId)),
      );
      return avis.when(
        loading: () => const SizedBox.shrink(),
        error: (_, _) => const SizedBox.shrink(),
        data: (avis) {
          if (avis == null) return const SizedBox.shrink();
          return Padding(
            padding: const EdgeInsets.only(top: Espacements.m),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${textes.avisEmprunteur} · ${demande.emprunteurNom}',
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: Espacements.s),
                Etoiles(note: avis.note),
                if (avis.commentaire.isNotEmpty) ...[
                  const SizedBox(height: Espacements.s),
                  Text(avis.commentaire, style: theme.textTheme.bodyMedium),
                ],
              ],
            ),
          );
        },
      );
    }
    if (uid != demande.emprunteurId) return const SizedBox.shrink();
    final mien = ref.watch(monAvisProvider(demande.id));
    return mien.when(
      loading: () => const SizedBox.shrink(),
      error: (_, _) => _Bouton(demande: demande),
      data: (avis) {
        if (avis == null) return _Bouton(demande: demande);
        return Padding(
          padding: const EdgeInsets.only(top: Espacements.m),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(textes.avisDejaDonne, style: theme.textTheme.titleSmall),
              const SizedBox(height: Espacements.s),
              Etoiles(note: avis.note),
              if (avis.commentaire.isNotEmpty) ...[
                const SizedBox(height: Espacements.s),
                Text(avis.commentaire, style: theme.textTheme.bodyMedium),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _Bouton extends StatelessWidget {
  const new({required this.demande});

  final Demande demande;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: Espacements.m),
    child: FilledButton.icon(
      onPressed: () => afficherFeuilleAvis(context, demande),
      icon: const Icon(Icons.star_outline),
      label: Text(AppLocalizations.of(context).avisLaisser),
    ),
  );
}
