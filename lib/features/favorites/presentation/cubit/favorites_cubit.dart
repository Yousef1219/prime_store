import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/favorites_repository.dart';

class FavoritesCubit extends Cubit<Set<String>> {
  FavoritesCubit(this._repository) : super(const <String>{});

  final FavoritesRepository _repository;

  Future<void> load() async => emit(await _repository.getSavedIds());

  Future<void> toggle(String productId) async =>
      emit(await _repository.toggle(productId));

  bool isSaved(String productId) => state.contains(productId);
}
