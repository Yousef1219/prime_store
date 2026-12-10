import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/account/presentation/pages/account_page.dart';
import '../../features/auth/presentation/pages/create_account_page.dart';
import '../../features/auth/presentation/pages/reset_password_page.dart';
import '../../features/auth/presentation/pages/sign_in_page.dart';
import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/catalog/presentation/cubit/products_cubit.dart';
import '../../features/catalog/presentation/pages/all_products_page.dart';
import '../../features/menu/presentation/pages/menu_page.dart';
import '../../features/product_details/presentation/pages/product_details_page.dart';
import '../../features/shell/presentation/pages/main_shell.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../di/injector.dart';
import 'app_routes.dart';

class AppRouter {
  const AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return _page(const SplashPage(), settings);
      case AppRoutes.home:
        return _page(const MainShell(), settings);
      case AppRoutes.product:
        final productId = settings.arguments! as String;
        return _page(ProductDetailsPage(productId: productId), settings);
      case AppRoutes.products:
        final args =
            (settings.arguments as Map<String, dynamic>?) ?? const {};
        return _page(
          BlocProvider(
            create: (_) => ProductsCubit(
              Injector.getProducts,
              categoryId: args['categoryId'] as String?,
            )..load(),
            child: AllProductsPage(
              title: (args['title'] as String?) ?? 'All Products',
              categoryId: args['categoryId'] as String?,
            ),
          ),
          settings,
        );
      case AppRoutes.cart:
        return _page(const CartPage(), settings);
      case AppRoutes.menu:
        return _page(const MenuPage(), settings);
      case AppRoutes.signIn:
        return _page(const SignInPage(), settings);
      case AppRoutes.createAccount:
        return _page(const CreateAccountPage(), settings);
      case AppRoutes.resetPassword:
        return _page(const ResetPasswordPage(), settings);
      default:
        return _page(const AccountPage(), settings);
    }
  }

  static MaterialPageRoute<dynamic> _page(Widget child, RouteSettings settings) {
    return MaterialPageRoute<dynamic>(
      builder: (_) => child,
      settings: settings,
    );
  }
}
