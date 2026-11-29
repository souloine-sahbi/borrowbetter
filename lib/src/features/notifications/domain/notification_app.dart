// Freezed écrit le nom de la classe dans ses constructeurs factory.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:borrowbetter/src/features/notifications/domain/type_notification.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_app.freezed.dart';

@freezed
abstract class NotificationApp with _$NotificationApp {
  const factory NotificationApp({
    required String id,
    required String destinataireId,
    required TypeNotification type,
    required String demandeId,
    required String objetTitre,
    required String acteurNom,
    required bool lu,
    required DateTime creeLe,
  }) = _NotificationApp;
}

@freezed
abstract class BrouillonNotification with _$BrouillonNotification {
  const factory BrouillonNotification({
    required String destinataireId,
    required TypeNotification type,
    required String demandeId,
    required String objetTitre,
    required String acteurNom,
  }) = _BrouillonNotification;
}
