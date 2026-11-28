import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/demandes/domain/filtre_demandes.dart';
import 'package:borrowbetter/src/features/demandes/presentation/carte_demande.dart';
import 'package:borrowbetter/src/routing/chemins.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/presentation/message_pour.dart';
import 'package:borrowbetter/src/shared/theme/dimensions.dart';
import 'package:borrowbetter/src/shared/widgets/centre_chargement.dart';
import 'package:borrowbetter/src/shared/widgets/erreur_vue.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ListeDemandes extends ConsumerWidget {
  const new({
    required this.source,
    required this.periode,
    required this.messageVide,
    this.afficherEmprunteur = false,
    super.key,
  });

  final StreamProvider<List<Demande>> source;
  final PeriodeDemandes periode;
  final String messageVide;
  final bool afficherEmprunteur;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textes = AppLocalizations.of(context);
    final demandes = ref.watch(source);
    return demandes.when(
      loading: () => const CentreChargement(),
      error: (erreur, trace) => ErreurVue(
        message: messagePour(textes, erreur),
        libelleReessayer: textes.actionReessayer,
        onReessayer: () => ref.invalidate(source),
      ),
      data: (toutes) {
        final visibles = filtrerDemandes(toutes, periode);
        if (visibles.isEmpty) return _Vide(message: messageVide);
        return ListView.separated(
          padding: const EdgeInsets.all(Espacements.l),
          itemCount: visibles.length,
          separatorBuilder: (_, _) => const SizedBox(height: Espacements.s),
          itemBuilder: (context, index) {
            final demande = visibles[index];
            return CarteDemande(
              demande: demande,
              afficherEmprunteur: afficherEmprunteur,
              onTap: () => context.push(Chemins.detailDemande(demande.id)),
            );
          },
        );
      },
    );
  }
}

class _Vide extends StatelessWidget {
  const new({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Espacements.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: 48,
              color: theme.colorScheme.outline,
            ),
            const SizedBox(height: Espacements.m),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
