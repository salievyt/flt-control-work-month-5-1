part of 'detail_bloc.dart';

abstract class DetailState extends BaseState {
  const DetailState();
}

class DetailInitial extends DetailState {
  const DetailInitial();
}

class DetailLoading extends DetailState {
  const DetailLoading();
}

class DetailLoaded extends DetailState {
  final ProductEntity product;

  const DetailLoaded(this.product);

  @override
  List<Object?> get props => [product];
}

class DetailError extends DetailState {
  final String message;

  const DetailError(this.message);

  @override
  List<Object?> get props => [message];
}
