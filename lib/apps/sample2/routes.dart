import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:go_router/go_router.dart';
import 'screens/home/home_screen.dart';
import 'screens/about/about_screen.dart';
import 'screens/features/features_screen.dart';
import 'screens/contact/contact_screen.dart';
import 'screens/join/join_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String about = '/about';
  static const String features = '/features';
  static const String contact = '/contact';
  static const String join = '/join';

  static final goRouter = GoRouter(
    observers: [
      FirebaseAnalyticsObserver(analytics: FirebaseAnalytics.instance) // page_view
    ],
    initialLocation: home,
    routes: [
      GoRoute(
        path: home,
        name: 'Home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: about,
        name: 'About',
        builder: (context, state) => const AboutScreen(),
      ),
      GoRoute(
        path: features,
        name: 'Features',
        builder: (context, state) => const FeaturesScreen(),
      ),
      GoRoute(
        path: contact,
        name: 'Contact',
        builder: (context, state) => const ContactScreen(),
      ),
      GoRoute(
        path: join,
        name: 'Join',
        builder: (context, state) => const JoinScreen(),
      ),
    ],
  );
}
