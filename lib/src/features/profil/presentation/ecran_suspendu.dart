import 'package:borrowbetter/src/features/auth/data/depot_auth.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/theme/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EcranSuspendu extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textes = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(Espacements.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.block, size: 48, color: theme.colorScheme.error),
              const SizedBox(height: Espacements.m),
              Text(textes.suspenduTitre, style: theme.textTheme.titleLarge),
              const SizedBox(height: Espacements.s),
              Text(textes.suspenduTexte, textAlign: TextAlign.center),
              const SizedBox(height: Espacements.l),
              OutlinedButton.icon(
                onPressed: () => ref.read(depotAuthProvider).deconnexion(),
                icon: const Icon(Icons.logout),
                label: Text(textes.authDeconnexion),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
