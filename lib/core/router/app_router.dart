import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

// Placeholder imports for screens that we will build
import '../../features/splash/splash_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/emergency/countdown_screen.dart';
import '../../features/emergency/ai_assistant_screen.dart';
import '../../features/emergency/emergency_status_screen.dart';
import '../../features/emergency/confirmation_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/contacts/contacts_screen.dart';
import '../../features/settings/settings_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/countdown',
        builder: (context, state) => const CountdownScreen(),
      ),
      GoRoute(
        path: '/ai-assistant',
        builder: (context, state) => const AiAssistantScreen(),
      ),
      GoRoute(
        path: '/emergency-status',
        builder: (context, state) => const EmergencyStatusScreen(),
      ),
      GoRoute(
        path: '/confirmation',
        builder: (context, state) => const ConfirmationScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/contacts',
        builder: (context, state) => const ContactsScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
}
