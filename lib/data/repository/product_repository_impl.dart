import 'package:dartz/dartz.dart';
import 'package:control_work1_month5/core/failure.dart';
import 'package:control_work1_month5/data/datasource/product_datasource.dart';
import 'package:control_work1_month5/domain/entity/product_entity.dart';
import 'package:control_work1_month5/domain/entity/products_entity.dart';
import 'package:control_work1_month5/domain/repository/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductDataSource dataSource;

  ProductRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, ProductsEntity>> getProducts({
    int? limit,
    int? skip,
    String? category,
    String? brand,
    String? sortBy,
    String? order,
  }) async {
    try {
      final result = await dataSource.getProducts(
        limit: limit,
        skip: skip,
        category: category,
        brand: brand,
        sortBy: sortBy,
        order: order,
      );
      return Right(result);
    } catch (e) {
      if (e is Failure) {
        return Left(e);
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProductEntity>> getProductById(int id) async {
    try {
      final result = await dataSource.getProductById(id);
      return Right(result);
    } catch (e) {
      if (e is Failure) {
        return Left(e);
      }
      return Left(ServerFailure(e.toString()));
    }
  }
}
