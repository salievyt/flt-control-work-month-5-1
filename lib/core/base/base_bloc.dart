import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:control_work1_month5/core/failure.dart';

abstract class BaseEvent extends Equatable {
  const BaseEvent();

  @override
  List<Object?> get props => [];
}

abstract class BaseState extends Equatable {
  const BaseState();

  @override
  List<Object?> get props => [];
}

class BaseInitial extends BaseState {}

class BaseLoading extends BaseState {}

class BaseError extends BaseState {
  final String message;

  const BaseError(this.message);

  @override
  List<Object?> get props => [message];
}

abstract class BaseBloc<Event extends BaseEvent, State extends BaseState>
    extends Bloc<Event, State> {
  BaseBloc(State initialState) : super(initialState);

  Future<void> executeUseCase<T>(
    Emitter<State> emit, {
    required Future<Either<Failure, T>> Function() useCaseCall,
    required State Function(T data) onSuccess,
    required State Function(String message) onError,
    State? loadingState,
  }) async {
    if (loadingState != null) emit(loadingState);
    final result = await useCaseCall();
    result.fold(
      (failure) => emit(onError(failure.message)),
      (data) => emit(onSuccess(data)),
    );
  }
}
