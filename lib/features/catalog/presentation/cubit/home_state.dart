import 'package:equatable/equatable.dart';

import '../../domain/entities/home_feed.dart';

enum HomeStatus { initial, loading, success, failure }

class HomeState extends Equatable {
  const HomeState({
    this.status = HomeStatus.initial,
    this.feed,
    this.error,
  });

  final HomeStatus status;
  final HomeFeed? feed;
  final String? error;

  bool get isLoading => status == HomeStatus.loading;

  @override
  List<Object?> get props => [status, feed, error];
}
