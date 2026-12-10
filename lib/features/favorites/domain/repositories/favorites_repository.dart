abstract class FavoritesRepository {
  Future<Set<String>> getSavedIds();

  Future<Set<String>> toggle(String productId);

  Future<bool> isSaved(String productId);
}
