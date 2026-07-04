import 'package:control_work1_month5/core/base/base_bloc.dart';
import 'package:control_work1_month5/domain/entity/product_entity.dart';
import 'package:control_work1_month5/domain/usecase/get_product_by_id_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'detail_entity.dart';
part 'detail_state.dart';

class DetailBloc extends BaseBloc<DetailEvent, DetailState> {
  final GetProductByIdUseCase getProductByIdUseCase;

  DetailBloc({required this.getProductByIdUseCase}) : super(const DetailInitial()) {
    on<LoadProduct>(_onLoadProduct);
  }

  Future<void> _onLoadProduct(
    LoadProduct event,
    Emitter<DetailState> emit,
  ) async {
    await executeUseCase(
      emit,
      loadingState: const DetailLoading(),
      useCaseCall: () => getProductByIdUseCase(event.id),
      onSuccess: (data) => DetailLoaded(data),
      onError: (message) => DetailError(message),
    );
  }
}
