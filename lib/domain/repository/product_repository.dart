import 'package:control_work1_month5/domain/entity/product_entity.dart';
import 'package:control_work1_month5/domain/entity/products_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:control_work1_month5/core/failure.dart';

abstract class ProductRepository {
  Future<Either<Failure, ProductsEntity>> getProducts({
    int? limit,
    String? category,
  });

  Future<Either<Failure, ProductEntity>> getProductById(int id);
}
