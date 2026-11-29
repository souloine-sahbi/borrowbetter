import 'dart:async';

import 'package:borrowbetter/src/features/auth/data/depot_auth.dart';
import 'package:borrowbetter/src/features/notifications/data/depot_jetons.dart';
import 'package:borrowbetter/src/features/notifications/data/depot_notifications_firestore.dart';
import 'package:borrowbetter/src/features/notifications/data/source_fcm.dart';
import 'package:borrowbetter/src/features/notifications/domain/depot_notifications.dart';
import 'package:borrowbetter/src/features/notifications/domain/notification_app.dart';
import 'package:borrowbetter/src/routing/chemins.dart';
import 'package:borrowbetter/src/routing/routeur.dart';
import 'package:borrowbetter/src/shared/domain/failure.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final cleMessager = GlobalKey<ScaffoldMessengerState>();

final depotNotificationsProvider = Provider<DepotNotifications>(
  (ref) => DepotNotificationsFirestore(FirebaseFirestore.instance),
);

final notificationsProvider = StreamProvider<List<NotificationApp>>((ref) {
  final compte = ref.watch(etatAuthProvider).value;
  if (compte == null) return const Stream<List<NotificationApp>>.empty();
  return ref.watch(depotNotificationsProvider).surveiller(compte.uid);
});

final nbNonLuesProvider = Provider<int>((ref) {
  final liste = ref.watch(notificationsProvider).value ?? const [];
  return liste.where((notification) => !notification.lu).length;
});

final gestionPushProvider = FutureProvider<void>((ref) async {
  final compte = ref.watch(etatAuthProvider).value;
  if (compte == null) return;

  const source = SourceFcm();
  final jetons = DepotJetons(FirebaseFirestore.instance);

  Future<void> enregistrer(String jeton) async {
    try {
      await jetons.enregistrer(compte.uid, jeton);
    } on Failure {
      // Réessaie au prochain lancement si l'enregistrement échoue.
    }
  }

  void ouvrir(MessagePush message) {
    final demande = message.demandeId;
    if (demande == null) return;
    unawaited(ref.read(routeurProvider).push(Chemins.detailDemande(demande)));
  }

  final abonnements = <StreamSubscription<Object?>>[
    source.jetonRafraichi.listen((jeton) {
      if (kDebugMode) debugPrint('Jeton FCM : $jeton');
      unawaited(enregistrer(jeton));
    }),
    source.premierPlan.listen((message) {
      final etat = cleMessager.currentState;
      final contexte = cleMessager.currentContext;
      if (etat == null || contexte == null || !contexte.mounted) return;
      final textes = AppLocalizations.of(contexte);
      etat.showSnackBar(
        SnackBar(
          content: Text(message.titre ?? message.corps ?? ''),
          action: message.demandeId == null
              ? null
              : SnackBarAction(
                  label: textes.notifPushVoir,
                  onPressed: () => ouvrir(message),
                ),
        ),
      );
    }),
    source.ouvertureDepuisArrierePlan.listen(ouvrir),
  ];
  ref.onDispose(() {
    for (final abonnement in abonnements) {
      unawaited(abonnement.cancel());
    }
  });

  await source.enregistrer();

  final initial = await source.messageInitial();
  if (initial != null) ouvrir(initial);
});
