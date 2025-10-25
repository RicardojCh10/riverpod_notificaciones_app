import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../core/notifications/notification_service.dart';

final notificationServiceProvider = FutureProvider<NotificationService>((ref) async {
  final svc = NotificationService();
  await svc.init();
  return svc;
});

final badgeCountProvider = StateProvider<int>((_) => 0);