import 'package:bon/src/presentation/choose_brand/screen/choose_brand_screen.dart';
import 'package:bon/src/presentation/dashboard/screen/dashboard_screen.dart';
import 'package:bon/src/presentation/rewards/screen/rewards_screen.dart';
import 'package:go_router/go_router.dart';

import 'app_routes.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.dashboardRoute,
    routes: [
      // Main Dashboard Route
      GoRoute(
        path: AppRoutes.dashboardRoute,
        name: 'dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),

      // Rewards Route
      GoRoute(
        path: AppRoutes.rewardsRoute,
        name: 'rewards',
        builder: (context, state) => const RewardsScreen(),
      ),

      // Choose Brand Route
      GoRoute(
        path: AppRoutes.chooseBrandRoute,
        name: 'choose_brand',
        builder: (context, state) => const ChooseBrandScreen(),
      ),
    ],
  );
}
