import 'package:dartz/dartz.dart';
import 'package:control_work1_month5/core/base/base_usecase.dart';
import 'package:control_work1_month5/core/failure.dart';
import 'package:control_work1_month5/domain/entity/products_entity.dart';
import 'package:control_work1_month5/domain/repository/product_repository.dart';

class GetProductsParams {
  final int? limit;
  final int? skip;
  final String? category;
  final String? brand;
  final String? sortBy;
  final String? order;

  const GetProductsParams({
    this.limit,
    this.skip,
    this.category,
    this.brand,
    this.sortBy,
    this.order,
  });
}

class GetProductsUseCase extends BaseUseCase<GetProductsParams, ProductsEntity> {
  final ProductRepository repository;

  GetProductsUseCase(this.repository);

  @override
  Future<Either<Failure, ProductsEntity>> call(GetProductsParams params) async {
    return await repository.getProducts(
      limit: params.limit,
      category: params.category,
    );
  }
}
