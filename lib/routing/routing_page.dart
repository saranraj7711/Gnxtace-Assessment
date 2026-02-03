import 'package:gnxtach/screence/product_screen_page.dart';
import 'package:go_router/go_router.dart';

import '../models/api_response_model.dart';
import '../screence/details_screen.dart';
import '../screence/login_page.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => LoginPage()),
    GoRoute(
      path: '/productscreen',
      builder: (context, state) => ProductScreenPage(),
    ),
    GoRoute(
      path: '/detailscreen',
      builder: (context, state) {
        final productData = state.extra as Products;

        return DetailsScreen(products: productData);
      },
    ),
  ],
);
