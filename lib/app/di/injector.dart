import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/cart/data/repositories/cart_repository_impl.dart';
import '../../features/cart/domain/repositories/cart_repository.dart';
import '../../features/catalog/data/datasources/catalog_local_data_source.dart';
import '../../features/catalog/data/repositories/catalog_repository_impl.dart';
import '../../features/catalog/domain/repositories/catalog_repository.dart';
import '../../features/catalog/domain/usecases/get_home_feed.dart';
import '../../features/catalog/domain/usecases/get_product_details.dart';
import '../../features/catalog/domain/usecases/get_products.dart';
import '../../features/favorites/data/repositories/favorites_repository_impl.dart';
import '../../features/favorites/domain/repositories/favorites_repository.dart';

/// Composition root. Everything the app needs is wired here, once.
///
/// Swapping the bundled catalog for a real API means changing
/// [catalogDataSource] only: the repository contract, use cases, cubits and
/// widgets stay exactly as they are.
class Injector {
  const Injector._();

  static final CatalogLocalDataSource catalogDataSource =
      CatalogAssetDataSource();
  static final CatalogRepository catalogRepository =
      CatalogRepositoryImpl(catalogDataSource);
  static final CartRepository cartRepository = CartRepositoryImpl();
  static final FavoritesRepository favoritesRepository =
      FavoritesRepositoryImpl();
  static final AuthRepository authRepository = AuthRepositoryImpl();

  static final GetHomeFeed getHomeFeed = GetHomeFeed(catalogRepository);
  static final GetProducts getProducts = GetProducts(catalogRepository);
  static final GetProductDetails getProductDetails =
      GetProductDetails(catalogRepository);
}
