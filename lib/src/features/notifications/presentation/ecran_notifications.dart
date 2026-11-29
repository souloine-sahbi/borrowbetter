import 'package:borrowbetter/src/features/notifications/domain/notification_app.dart';
import 'package:borrowbetter/src/features/notifications/domain/type_notification.dart';
import 'package:borrowbetter/src/features/notifications/presentation/notifications_providers.dart';
import 'package:borrowbetter/src/routing/chemins.dart';
import 'package:borrowbetter/src/shared/domain/failure.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/presentation/message_pour.dart';
import 'package:borrowbetter/src/shared/theme/dimensions.dart';
import 'package:borrowbetter/src/shared/widgets/centre_chargement.dart';
import 'package:borrowbetter/src/shared/widgets/erreur_vue.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class EcranNotifications extends ConsumerWidget {
  const new({super.key});

  Future<void> _ouvrir(
    BuildContext context,
    WidgetRef ref,
    NotificationApp notification,
  ) async {
    final routeur = GoRouter.of(context);
    if (!notification.lu) {
      try {
        await ref.read(depotNotificationsProvider).marquerLue(notification.id);
      } on Failure {
        // On ouvre la demande même si le marquage échoue.
      }
    }
    await routeur.push(Chemins.detailDemande(notification.demandeId));
  }

  Future<void> _toutMarquerLu(
    BuildContext context,
    WidgetRef ref,
    List<NotificationApp> liste,
  ) async {
    final textes = AppLocalizations.of(context);
    final messager = ScaffoldMessenger.of(context);
    try {
      await ref.read(depotNotificationsProvider).marquerToutesLues([
        for (final notification in liste)
          if (!notification.lu) notification.id,
      ]);
    } on Failure catch (erreur) {
      messager.showSnackBar(
        SnackBar(content: Text(messagePour(textes, erreur))),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textes = AppLocalizations.of(context);
    final notifications = ref.watch(notificationsProvider);
    final liste = notifications.value ?? const <NotificationApp>[];
    return Scaffold(
      appBar: AppBar(
        title: Text(textes.notifTitre),
        actions: [
          if (liste.any((notification) => !notification.lu))
            IconButton(
              tooltip: textes.notifToutLu,
              icon: const Icon(Icons.done_all),
              onPressed: () => _toutMarquerLu(context, ref, liste),
            ),
        ],
      ),
      body: notifications.when(
        loading: () => const CentreChargement(),
        error: (erreur, trace) => ErreurVue(
          message: messagePour(textes, erreur),
          libelleReessayer: textes.actionReessayer,
          onReessayer: () => ref.invalidate(notificationsProvider),
        ),
        data: (liste) {
          if (liste.isEmpty) return const _Vide();
          return ListView.separated(
            padding: const EdgeInsets.all(Espacements.l),
            itemCount: liste.length,
            separatorBuilder: (_, _) => const SizedBox(height: Espacements.s),
            itemBuilder: (context, index) => _Tuile(
              notification: liste[index],
              onTap: () => _ouvrir(context, ref, liste[index]),
            ),
          );
        },
      ),
    );
  }
}

IconData _icone(TypeNotification type) => switch (type) {
  TypeNotification.nouvelleDemande => Icons.mail_outline,
  TypeNotification.acceptee => Icons.check_circle_outline,
  TypeNotification.refusee => Icons.cancel_outlined,
  TypeNotification.annulee => Icons.block,
  TypeNotification.enCours => Icons.swap_horiz,
  TypeNotification.terminee => Icons.inventory_2_outlined,
  TypeNotification.avisRecu => Icons.star_outline,
};

class _Tuile extends StatelessWidget {
  const new({required this.notification, required this.onTap});

  final NotificationApp notification;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textes = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final langue = Localizations.localeOf(context).languageCode;
    final date = DateFormat.yMMMd(langue).add_Hm().format(notification.creeLe);
    return Card(
      color: notification.lu ? null : scheme.primaryContainer,
      child: ListTile(
        onTap: onTap,
        leading: Icon(_icone(notification.type), color: scheme.primary),
        title: Text(
          textes.notifMessage(
            notification.type.name,
            notification.acteurNom,
            notification.objetTitre,
          ),
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: notification.lu ? FontWeight.w400 : FontWeight.w700,
          ),
        ),
        subtitle: Text(date),
        trailing: notification.lu
            ? null
            : Icon(Icons.circle, size: 10, color: scheme.primary),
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
            Icon(
              Icons.notifications_none,
              size: 48,
              color: theme.colorScheme.outline,
            ),
            const SizedBox(height: Espacements.m),
            Text(
              AppLocalizations.of(context).notifVide,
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
