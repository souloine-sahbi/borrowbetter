import 'package:borrowbetter/src/features/notifications/domain/notification_app.dart';

abstract interface class DepotNotifications {
  Stream<List<NotificationApp>> surveiller(String uid);

  Future<void> creer(
    BrouillonNotification brouillon, {
    required String auteurId,
  });

  Future<void> marquerLue(String id);

  Future<void> marquerToutesLues(Iterable<String> ids);
}
