import 'package:flutter_store_app/core/navigation/route_name.dart';
import 'package:flutter_store_app/presentation/screens/all_product_screen.dart';
import 'package:flutter_store_app/presentation/screens/cart_screen.dart';
import 'package:flutter_store_app/presentation/screens/product_info_screen.dart';
import 'package:flutter_store_app/presentation/widgets/nav_bar_widget.dart';
import 'package:go_router/go_router.dart';

class NavigationRouter {
  NavigationRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: RouteName.allProductScreen,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            NavBarWidget(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteName.allProductScreen,
                builder: (context, state) => const AllProductScreen(),
                routes: [
                  GoRoute(
                    path: '${RouteName.productInfoScreen}:id',
                    builder: (context, state) {
                      final int id =
                          int.tryParse(state.pathParameters['id']!) ?? 0;
                      return ProductInfoScreen(id: id);
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteName.cartScreen,
                builder: (context, state) => CartScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
