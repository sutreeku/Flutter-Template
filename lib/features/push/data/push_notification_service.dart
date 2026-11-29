import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:talker/talker.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Keep minimal — full init happens in app isolate.
}

class PushNotificationService {
  PushNotificationService({
    required Talker talker,
    FirebaseMessaging? messaging,
  })  : _talker = talker,
        _messaging = messaging ?? FirebaseMessaging.instance;

  final Talker _talker;
  final FirebaseMessaging _messaging;

  Future<void> init() async {
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    final settings = await _messaging.requestPermission();
    _talker.info('Push permission: ${settings.authorizationStatus}');

    final token = await _messaging.getToken();
    _talker.info('FCM token: $token');

    FirebaseMessaging.onMessage.listen((message) {
      _talker.info('FCM foreground: ${message.messageId}');
    });

    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      _talker.info('FCM opened app: ${message.messageId}');
    });
  }
}
