import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:material_ui/material_ui.dart';

import '../screens/meal_detail_screen.dart';

class NotificationService {
  static final navigatorKey = GlobalKey<NavigatorState>();
  Future<void> init() async {
    final messaging = FirebaseMessaging.instance;
    FirebaseMessaging.onMessageOpenedApp.listen((_) => _openRandomMeal());
    await messaging.requestPermission();
    final message = await messaging.getInitialMessage();
    if (message != null) _openRandomMeal();
    await messaging.subscribeToTopic('daily_recipe');
  }

  void _openRandomMeal() {
    navigatorKey.currentState?.push(
      MaterialPageRoute(builder: (context) => const MealDetailScreen()),
    );
  }
}