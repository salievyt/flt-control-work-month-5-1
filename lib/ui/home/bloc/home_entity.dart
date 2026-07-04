part of 'home_bloc.dart';

abstract class HomeEvent extends BaseEvent {
  const HomeEvent();
}

class LoadProducts extends HomeEvent {
  final int? limit;

  const LoadProducts({
    this.limit,
  });

  @override
  List<Object?> get props => [limit];
}
