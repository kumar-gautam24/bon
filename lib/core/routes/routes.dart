import 'package:bon/src/presentation/choose_brand/screen/choose_brand_screen.dart';
import 'package:bon/src/presentation/rewards/screen/rewards_screen.dart';
import 'package:go_router/go_router.dart';

import 'app_routes.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.rewardsRoute,
    routes: [
      GoRoute(
        path: AppRoutes.rewardsRoute,
        name: 'rewards',
        builder: (context, state) => const RewardsScreen(),
      ),
      GoRoute(
        path: AppRoutes.chooseBrandRoute,
        name: 'choose_brand',
        builder: (context, state) => const ChooseBrandScreen(),
      ),
    ],
  );
}
