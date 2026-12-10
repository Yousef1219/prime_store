import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_home_feed.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getHomeFeed) : super(const HomeState());

  final GetHomeFeed _getHomeFeed;

  Future<void> load() async {
    emit(const HomeState(status: HomeStatus.loading));
    try {
      final feed = await _getHomeFeed();
      emit(HomeState(status: HomeStatus.success, feed: feed));
    } catch (error) {
      emit(HomeState(status: HomeStatus.failure, error: '$error'));
    }
  }
}
