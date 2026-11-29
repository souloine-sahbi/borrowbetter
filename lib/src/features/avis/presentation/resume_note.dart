import 'package:borrowbetter/src/features/avis/domain/calcul_avis.dart';
import 'package:borrowbetter/src/features/avis/presentation/avis_providers.dart';
import 'package:borrowbetter/src/routing/chemins.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class ResumeNote extends ConsumerWidget {
  const new({required this.uid, super.key});

  final String uid;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textes = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final liste = ref.watch(avisRecusProvider(uid)).value ?? const [];
    final moyenne = moyenneNotes(liste);
    final note = NumberFormat.decimalPatternDigits(
      locale: Localizations.localeOf(context).toString(),
      decimalDigits: 1,
    );
    final libelle = moyenne == null
        ? textes.avisAucun
        : '${note.format(moyenne)} · ${textes.avisNb(liste.length)}';
    return Center(
      child: TextButton.icon(
        onPressed: () => context.push(Chemins.avisDe(uid)),
        icon: Icon(Icons.star, size: 18, color: scheme.primary),
        label: Text(libelle),
      ),
    );
  }
}
