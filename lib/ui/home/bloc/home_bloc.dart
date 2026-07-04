import 'package:control_work1_month5/core/base/base_bloc.dart';
import 'package:control_work1_month5/domain/entity/products_entity.dart';
import 'package:control_work1_month5/domain/usecase/get_products_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'home_entity.dart';
part 'home_state.dart';

class HomeBloc extends BaseBloc<HomeEvent, HomeState> {
  final GetProductsUseCase getProductsUseCase;

  HomeBloc({required this.getProductsUseCase}) : super(const HomeInitial()) {
    on<LoadProducts>(_onLoadProducts);
  }

  Future<void> _onLoadProducts(
    LoadProducts event,
    Emitter<HomeState> emit,
  ) async {
    await executeUseCase(
      emit,
      loadingState: const HomeLoading(),
      useCaseCall: () => getProductsUseCase(
        GetProductsParams(limit: event.limit),
      ),
      onSuccess: (data) => HomeLoaded(data),
      onError: (message) => HomeError(message),
    );
  }
}
