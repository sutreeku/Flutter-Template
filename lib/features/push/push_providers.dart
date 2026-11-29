import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komandor_start/features/push/data/push_notification_service.dart';
import 'package:komandor_start/shared/logging/app_providers.dart';

final pushNotificationServiceProvider = Provider<PushNotificationService>((ref) {
  return PushNotificationService(talker: ref.watch(talkerProvider));
});
