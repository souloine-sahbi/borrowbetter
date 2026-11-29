import 'package:borrowbetter/src/features/notifications/presentation/notifications_providers.dart';
import 'package:borrowbetter/src/routing/chemins.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class BoutonNotifications extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nombre = ref.watch(nbNonLuesProvider);
    return IconButton(
      tooltip: AppLocalizations.of(context).notifTitre,
      icon: Badge(
        isLabelVisible: nombre > 0,
        label: Text(nombre > 99 ? '99+' : '$nombre'),
        child: const Icon(Icons.notifications_outlined),
      ),
      onPressed: () => context.push(Chemins.notifications),
    );
  }
}
