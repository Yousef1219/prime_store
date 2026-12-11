import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prime_store/app/di/injector.dart';
import 'package:prime_store/core/theme/app_theme.dart';
import 'package:prime_store/core/theme/theme_cubit.dart';
import 'package:prime_store/features/account/presentation/pages/account_page.dart';
import 'package:prime_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:prime_store/features/auth/presentation/pages/create_account_page.dart';
import 'package:prime_store/features/auth/presentation/pages/reset_password_page.dart';
import 'package:prime_store/features/auth/presentation/pages/sign_in_page.dart';
import 'package:prime_store/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:prime_store/features/cart/presentation/pages/cart_page.dart';
import 'package:prime_store/features/catalog/domain/entities/product.dart';
import 'package:prime_store/features/catalog/presentation/cubit/products_cubit.dart';
import 'package:prime_store/features/catalog/presentation/pages/all_products_page.dart';
import 'package:prime_store/features/catalog/presentation/pages/browse_page.dart';
import 'package:prime_store/features/catalog/presentation/pages/home_page.dart';
import 'package:prime_store/features/favorites/presentation/cubit/favorites_cubit.dart';
import 'package:prime_store/features/favorites/presentation/pages/saved_page.dart';
import 'package:prime_store/features/menu/presentation/pages/menu_page.dart';
import 'package:prime_store/features/product_details/presentation/pages/product_details_page.dart';

Product _product(String id, String name, double price, {double? old}) => Product(
      id: id,
      name: name,
      brand: 'Nike',
      categoryId: 'shoes',
      subCategoryId: 'sneakers',
      price: price,
      oldPrice: old,
      rating: 4.8,
      reviews: 124,
      colour: 'Terracotta/White',
      sizes: const ['40', '41', '42', '43', '44'],
      images: const ['court-low-01.jpg'],
      description: 'Full-grain tumbled leather upper paired with a cushioned '
          'cupsole for all-day wear. Finished with tonal stitching.',
      tags: const ['featured'],
    );

Widget _app(Widget page, {required bool dark}) {
  final cart = CartCubit(Injector.cartRepository);
  final favorites = FavoritesCubit(Injector.favoritesRepository);
  return MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => ThemeCubit()),
      BlocProvider.value(value: cart),
      BlocProvider.value(value: favorites),
      BlocProvider(create: (_) => AuthCubit(Injector.authRepository)),
    ],
    child: MaterialApp(
      theme: dark ? AppTheme.dark : AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      home: page,
    ),
  );
}

Future<List<String>> _render(
  WidgetTester tester,
  Widget page,
  Size size, {
  required bool dark,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  final errors = <String>[];
  final previous = FlutterError.onError;
  FlutterError.onError = (details) => errors.add(details.exceptionAsString());
  await tester.pumpWidget(_app(page, dark: dark));
  for (var i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 400));
  }
  FlutterError.onError = previous;
  tester.view.reset();
  return errors;
}

const _fontFiles = <String, List<String>>{
  'SpaceGrotesk': [
    'SpaceGrotesk-Regular.ttf',
    'SpaceGrotesk-Medium.ttf',
    'SpaceGrotesk-SemiBold.ttf',
    'SpaceGrotesk-Bold.ttf',
  ],
  'PlusJakartaSans': [
    'PlusJakartaSans-Regular.ttf',
    'PlusJakartaSans-Medium.ttf',
    'PlusJakartaSans-SemiBold.ttf',
    'PlusJakartaSans-Bold.ttf',
    'PlusJakartaSans-ExtraBold.ttf',
  ],
  'JetBrainsMono': [
    'JetBrainsMono-Regular.ttf',
    'JetBrainsMono-Medium.ttf',
    'JetBrainsMono-SemiBold.ttf',
    'JetBrainsMono-Bold.ttf',
  ],
};

/// Loads the real bundled fonts so text metrics match the shipped app instead
/// of the test placeholder font.
Future<void> _loadFonts() async {
  for (final entry in _fontFiles.entries) {
    final loader = FontLoader(entry.key);
    for (final file in entry.value) {
      loader.addFont(rootBundle.load('assets/fonts/$file'));
    }
    await loader.load();
  }
}

void main() {
  setUpAll(_loadFonts);
  const sizes = <String, Size>{
    'small': Size(360, 640),
    'normal': Size(390, 844),
    'large': Size(430, 932),
  };

  final screens = <String, Widget Function()>{
    'splash->home': () => const HomePage(),
    'browse': () => const BrowsePage(),
    'saved': () => const SavedPage(),
    'account': () => const AccountPage(),
    'menu': () => const MenuPage(),
    'cart-empty': () => const CartPage(),
    'details': () => const ProductDetailsPage(productId: 'court-low-01'),
    'products': () => BlocProvider(
          create: (_) => ProductsCubit(Injector.getProducts)..load(),
          child: const AllProductsPage(title: 'All Products'),
        ),
    'sign-in': () => const SignInPage(),
    'create-account': () => const CreateAccountPage(),
    'reset-password': () => const ResetPasswordPage(),
  };

  for (final entry in sizes.entries) {
    for (final dark in [false, true]) {
      for (final screen in screens.entries) {
        testWidgets(
            '${screen.key} at ${entry.key} ${dark ? 'dark' : 'light'}',
            (tester) async {
          final errors =
              await _render(tester, screen.value(), entry.value, dark: dark);
          // ignore: avoid_print
          print('RESULT|${screen.key}|${entry.key}|${dark ? 'dark' : 'light'}|'
              '${errors.isEmpty ? 'OK' : errors.join(' ;; ')}');
          expect(errors, isEmpty, reason: errors.join('\n'));
        });
      }
    }
  }

  // States with content: a full bag and saved items.
  for (final entry in sizes.entries) {
    testWidgets('cart-with-items at ${entry.key}', (tester) async {
      final cart = CartCubit(Injector.cartRepository);
      await cart.add(_product('a', 'Court Low 01', 2800, old: 3500),
          quantity: 2);
      await cart.add(_product('b', 'Studio ANC Max', 5200), quantity: 1);
      tester.view.physicalSize = entry.value;
      tester.view.devicePixelRatio = 1.0;
      final errors = <String>[];
      final previous = FlutterError.onError;
      FlutterError.onError = (details) => errors.add(details.exceptionAsString());
      await tester.pumpWidget(_app(const CartPage(), dark: false));
      await tester.pump(const Duration(milliseconds: 400));
      FlutterError.onError = previous;
      tester.view.reset();
      // ignore: avoid_print
      print('RESULT|cart-filled|${entry.key}|light|'
          '${errors.isEmpty ? 'OK' : errors.join(' ;; ')}');
      expect(errors, isEmpty, reason: errors.join('\n'));
    });

    testWidgets('saved-with-items at ${entry.key}', (tester) async {
      final favorites = FavoritesCubit(Injector.favoritesRepository);
      await favorites.toggle('court-low-01');
      await favorites.toggle('studio-tote');
      tester.view.physicalSize = entry.value;
      tester.view.devicePixelRatio = 1.0;
      final errors = <String>[];
      final previous = FlutterError.onError;
      FlutterError.onError = (details) => errors.add(details.exceptionAsString());
      await tester.pumpWidget(_app(const SavedPage(), dark: false));
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 400));
      }
      FlutterError.onError = previous;
      tester.view.reset();
      // ignore: avoid_print
      print('RESULT|saved-filled|${entry.key}|light|'
          '${errors.isEmpty ? 'OK' : errors.join(' ;; ')}');
      expect(errors, isEmpty, reason: errors.join('\n'));
    });
  }
}
