import '../../domain/repositories/favorites_repository.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final Set<String> _ids = <String>{};

  @override
  Future<Set<String>> getSavedIds() async => Set.unmodifiable(_ids);

  @override
  Future<Set<String>> toggle(String productId) async {
    if (!_ids.remove(productId)) _ids.add(productId);
    return getSavedIds();
  }

  @override
  Future<bool> isSaved(String productId) async => _ids.contains(productId);
}
