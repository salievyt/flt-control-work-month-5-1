import 'package:control_work1_month5/core/base/base_entity.dart';
import 'package:control_work1_month5/domain/entity/product_entity.dart';

class ProductsEntity extends BaseEntity {
  final List<ProductEntity> products;


  const ProductsEntity({
    required this.products,
  });

  factory ProductsEntity.fromJson(Map<String, dynamic> json) {
    return ProductsEntity(
      products: (json['products'] as List<dynamic>)
          .map((e) => ProductEntity.fromJson(e as Map<String, dynamic>))
          .toList(),

    );
  }

  @override
  List<Object?> get props => [products];
}
