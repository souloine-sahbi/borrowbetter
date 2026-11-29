import 'package:borrowbetter/src/features/avis/domain/avis.dart';
import 'package:borrowbetter/src/features/avis/domain/calcul_avis.dart';
import 'package:borrowbetter/src/features/avis/presentation/avis_providers.dart';
import 'package:borrowbetter/src/features/avis/presentation/etoiles.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/presentation/message_pour.dart';
import 'package:borrowbetter/src/shared/theme/dimensions.dart';
import 'package:borrowbetter/src/shared/widgets/centre_chargement.dart';
import 'package:borrowbetter/src/shared/widgets/erreur_vue.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class EcranAvis extends ConsumerWidget {
  const new({required this.uid, super.key});

  final String uid;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textes = AppLocalizations.of(context);
    final avis = ref.watch(avisRecusProvider(uid));
    return Scaffold(
      appBar: AppBar(title: Text(textes.avisRecus)),
      body: avis.when(
        loading: () => const CentreChargement(),
        error: (erreur, trace) => ErreurVue(
          message: messagePour(textes, erreur),
          libelleReessayer: textes.actionReessayer,
          onReessayer: () => ref.invalidate(avisRecusProvider(uid)),
        ),
        data: (liste) {
          if (liste.isEmpty) return const _Vide();
          return ListView.separated(
            padding: const EdgeInsets.all(Espacements.l),
            itemCount: liste.length + 1,
            separatorBuilder: (_, _) => const SizedBox(height: Espacements.s),
            itemBuilder: (context, index) => index == 0
                ? _Entete(liste: liste)
                : _Carte(avis: liste[index - 1]),
          );
        },
      ),
    );
  }
}

class _Entete extends StatelessWidget {
  const new({required this.liste});

  final List<Avis> liste;

  @override
  Widget build(BuildContext context) {
    final textes = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final moyenne = moyenneNotes(liste) ?? 0;
    final texte = NumberFormat.decimalPatternDigits(
      locale: Localizations.localeOf(context).toString(),
      decimalDigits: 1,
    ).format(moyenne);
    return Padding(
      padding: const EdgeInsets.only(bottom: Espacements.s),
      child: Row(
        children: [
          Text(
            texte,
            style: theme.textTheme.headlineMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: Espacements.m),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Etoiles(note: moyenne.round()),
              Text(
                textes.avisNb(liste.length),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Carte extends StatelessWidget {
  const new({required this.avis});

  final Avis avis;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final couleur = theme.colorScheme.onSurfaceVariant;
    final date = DateFormat.yMMMd(Localizations.localeOf(context).languageCode)
        .format(avis.creeLe);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Espacements.m),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Etoiles(note: avis.note, taille: 18),
                const Spacer(),
                Text(
                  date,
                  style: theme.textTheme.bodySmall?.copyWith(color: couleur),
                ),
              ],
            ),
            if (avis.commentaire.isNotEmpty) ...[
              const SizedBox(height: Espacements.s),
              Text(avis.commentaire, style: theme.textTheme.bodyMedium),
            ],
            const SizedBox(height: Espacements.s),
            Text(
              [
                avis.auteurNom,
                avis.objetTitre,
              ].where((valeur) => valeur.isNotEmpty).join(' · '),
              style: theme.textTheme.bodySmall?.copyWith(color: couleur),
            ),
          ],
        ),
      ),
    );
  }
}

class _Vide extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Espacements.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.star_border, size: 48, color: theme.colorScheme.outline),
            const SizedBox(height: Espacements.m),
            Text(
              AppLocalizations.of(context).avisVide,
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
