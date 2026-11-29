import 'package:borrowbetter/src/features/admin/presentation/admin_providers.dart';
import 'package:borrowbetter/src/features/auth/data/depot_auth.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/presentation/message_pour.dart';
import 'package:borrowbetter/src/shared/theme/dimensions.dart';
import 'package:borrowbetter/src/shared/widgets/centre_chargement.dart';
import 'package:borrowbetter/src/shared/widgets/erreur_vue.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Montre [enfant] seulement si `admins/{uid}` existe. L'interface ne protège
/// rien : ce sont les règles Firestore qui font foi.
class GardeAdmin extends ConsumerWidget {
  const new({required this.enfant, super.key});

  final Widget enfant;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textes = AppLocalizations.of(context);
    return ref
        .watch(estAdminProvider)
        .when(
          loading: () => const Scaffold(body: CentreChargement()),
          error: (erreur, trace) => Scaffold(
            body: ErreurVue(
              message: messagePour(textes, erreur),
              libelleReessayer: textes.actionReessayer,
              onReessayer: () => ref.invalidate(estAdminProvider),
            ),
          ),
          data: (ok) => ok ? enfant : const _AccesRefuse(),
        );
  }
}

class _AccesRefuse extends ConsumerWidget {
  const new();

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
              Icon(
                Icons.lock_outline,
                size: 48,
                color: theme.colorScheme.error,
              ),
              const SizedBox(height: Espacements.m),
              Text(textes.adminAccesRefuse, style: theme.textTheme.titleLarge),
              const SizedBox(height: Espacements.s),
              Text(textes.adminAccesRefuseTexte, textAlign: TextAlign.center),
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
