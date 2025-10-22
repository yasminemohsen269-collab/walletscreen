import 'package:go_router/go_router.dart';
import 'package:walletscreen/routing/app_routes.dart';
import 'package:walletscreen/views/home_view.dart';

class RouterGenerationConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.homeView,
    routes: [
      GoRoute(
        path: AppRoutes.homeView,
        builder: (context, state) => const HomeView(),
      ),
    ],
  );
}
