import 'package:control_work1_month5/core/network/api_exception.dart';
import 'package:control_work1_month5/domain/entity/product_entity.dart';
import 'package:control_work1_month5/domain/entity/products_entity.dart';
import 'package:dio/dio.dart';

abstract class ProductDataSource {
  Future<ProductsEntity> getProducts({
    int? limit,
    int? skip,
    String? category,
    String? brand,
    String? sortBy,
    String? order,
  });

  Future<ProductEntity> getProductById(int id);
}

class ProductRemoteDataSource implements ProductDataSource {
  final Dio dio;

  ProductRemoteDataSource(this.dio);

  @override
  Future<ProductsEntity> getProducts({
    int? limit,
    int? skip,
    String? category,
    String? brand,
    String? sortBy,
    String? order,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (limit != null) queryParams['limit'] = limit;
      if (skip != null) queryParams['skip'] = skip;
      if (category != null) queryParams['category'] = category;
      if (brand != null) queryParams['brand'] = brand;
      if (sortBy != null) queryParams['sortBy'] = sortBy;
      if (order != null) queryParams['order'] = order;

      final response = await dio.get(
        'products',
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        return ProductsEntity.fromJson(data);
      }

      throw ApiErrorException.fromResponse(
        statusCode: response.statusCode ?? 500,
        response: response.data,
      );
    } on DioException catch (e) {
      throw ApiErrorException.fromDioError(e);
    }
  }

  @override
  Future<ProductEntity> getProductById(int id) async {
    try {
      final response = await dio.get('products/$id');

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        return ProductEntity.fromJson(data);
      }

      throw ApiErrorException.fromResponse(
        statusCode: response.statusCode ?? 500,
        response: response.data,
      );
    } on DioException catch (e) {
      throw ApiErrorException.fromDioError(e);
    }
  }
}
