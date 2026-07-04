import 'package:dartz/dartz.dart';
import 'package:control_work1_month5/core/base/base_usecase.dart';
import 'package:control_work1_month5/core/failure.dart';
import 'package:control_work1_month5/domain/entity/product_entity.dart';
import 'package:control_work1_month5/domain/repository/product_repository.dart';

class GetProductByIdUseCase extends BaseUseCase<int, ProductEntity> {
  final ProductRepository repository;

  GetProductByIdUseCase(this.repository);

  @override
  Future<Either<Failure, ProductEntity>> call(int params) async {
    return await repository.getProductById(params);
  }
}
