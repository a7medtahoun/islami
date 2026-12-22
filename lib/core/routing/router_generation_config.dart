import 'package:go_router/go_router.dart';
import 'package:islam_app/core/routing/app_route.dart';
import 'package:islam_app/features/hadethScreen/presentation/hadeth_screen.dart';
import 'package:islam_app/features/main_layout/presentation/main_layout_screen.dart';
import 'package:islam_app/features/introScreen/presentation/intro_screen.dart';
import 'package:islam_app/features/radioScreen/presentation/radio_screen.dart';
import 'package:islam_app/features/sebhaScreen/presentation/sebha_screen.dart';
import 'package:islam_app/features/souraDetailsScreen/presentation/soura_details_screen.dart';
import 'package:islam_app/features/timeScreen/presentation/time_screen.dart';

class RouterGenerationConfig {
  static GoRouter router = GoRouter(
    initialLocation: AppRoute.introScreen,
    routes: [
      GoRoute(
        path: AppRoute.introScreen,
        builder: (context, state) => IntroScreen(),
      ),
      GoRoute(
        path: AppRoute.mainLayoutScreen,
        builder: (context, state) => MainLayoutScreen(),
      ),
      GoRoute(
        path: AppRoute.souraDetailsScreen,
        builder: (context, state) =>  SouraDetailsScreen(),
      ),
      GoRoute(
        path: AppRoute.hadethScreen,
        builder: (context, state) =>  HadethScreen(),
      ),
      GoRoute(
        path: AppRoute.radioScreen,
        builder: (context, state) =>  RadioScreen(),
      ),
      GoRoute(
        path: AppRoute.timeScreen,
        builder: (context, state) =>  TimeScreen(),
      ),
      GoRoute(
        path: AppRoute.sebhaScreen,
        builder: (context, state) =>  SebhaScreen(),
      ),
    ],
  );
}
