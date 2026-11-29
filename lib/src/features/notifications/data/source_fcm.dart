import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

typedef MessagePush = ({String? titre, String? corps, String? demandeId});

MessagePush _versMessage(RemoteMessage message) {
  final demande = message.data['demandeId'];
  return (
    titre: message.notification?.title,
    corps: message.notification?.body,
    demandeId: demande is String ? demande : null,
  );
}

@pragma('vm:entry-point')
Future<void> gestionnaireArrierePlan(RemoteMessage message) async {
  await Firebase.initializeApp();
}

void enregistrerGestionnaireArrierePlan() {
  FirebaseMessaging.onBackgroundMessage(gestionnaireArrierePlan);
}

class SourceFcm {
  const new();

  Future<void> enregistrer() async {
    try {
      final reglages = await FirebaseMessaging.instance.requestPermission();
      if (reglages.authorizationStatus == AuthorizationStatus.denied) {
        return;
      }
      await FirebaseMessaging.instance.register();
    } on FirebaseException {
      return;
    }
  }

  Stream<String> get jetonRafraichi => FirebaseMessaging.instance.onRegistered;

  Stream<MessagePush> get premierPlan =>
      FirebaseMessaging.onMessage.map(_versMessage);

  Stream<MessagePush> get ouvertureDepuisArrierePlan =>
      FirebaseMessaging.onMessageOpenedApp.map(_versMessage);

  Future<MessagePush?> messageInitial() async {
    final message = await FirebaseMessaging.instance.getInitialMessage();
    return message == null ? null : _versMessage(message);
  }
}
