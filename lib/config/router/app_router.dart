import 'package:go_router/go_router.dart';
import 'package:widgets_app/config/presentation/screens/animated/animated_screen.dart';
import 'package:widgets_app/config/presentation/screens/app_tutorial/app_tutorial_screen.dart';
import 'package:widgets_app/config/presentation/screens/buttons/buttons_screen.dart';
import 'package:widgets_app/config/presentation/screens/cards/cards_screen.dart';
import 'package:widgets_app/config/presentation/screens/home/home_screen.dart';
import 'package:widgets_app/config/presentation/screens/infinite_scroll/infinite_scroll_screen.dart';
import 'package:widgets_app/config/presentation/screens/ui_controls/ui_controls_screen.dart';
import 'package:widgets_app/config/presentation/screens/progress/progress_screen.dart';
import 'package:widgets_app/config/presentation/screens/snackbar/snackbar_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const Home()),
    GoRoute(
      path: '/buttons',
      builder: (context, state) => const ButtonsScreen(),
    ),
    GoRoute(path: '/cards', builder: (context, state) => const CardsScreen()),
    GoRoute(
      path: '/animated',
      builder: (context, state) => const AnimatedScreen(),
    ),
    GoRoute(
      path: '/app_tutorial',
      builder: (context, state) => const AppTutorialScreen(),
    ),
    GoRoute(
      path: '/infinite_scroll',
      builder: (context, state) => const InfiniteScrollScreen(),
    ),
    GoRoute(
      path: '/iu_controls',
      builder: (context, state) => const UiControlsScreen(),
    ),
    GoRoute(
      path: '/progress',
      builder: (context, state) => const ProgressScreen(),
    ),
    GoRoute(
      path: '/snackbar',
      builder: (context, state) => const SnackbarScreen(),
    ),
  ],
);
