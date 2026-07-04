import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:control_work1_month5/core/network/api_client.dart';
import 'package:control_work1_month5/core/network/interceptor.dart';
import 'package:control_work1_month5/data/datasource/product_datasource.dart';
import 'package:control_work1_month5/data/repository/product_repository_impl.dart';
import 'package:control_work1_month5/domain/repository/product_repository.dart';
import 'package:control_work1_month5/domain/usecase/get_product_by_id_usecase.dart';
import 'package:control_work1_month5/domain/usecase/get_products_usecase.dart';
import 'package:control_work1_month5/ui/home/bloc/home_bloc.dart';
import 'package:control_work1_month5/ui/detail/bloc/detail_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton<Dio>(() {
    final apiClient = ApiClient();
    apiClient.dio.interceptors.add(ApiInterceptor());
    return apiClient.dio;
  });

  sl.registerLazySingleton<ProductDataSource>(
    () => ProductRemoteDataSource(sl<Dio>()),
  );

  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(sl<ProductDataSource>()),
  );

  sl.registerLazySingleton(
    () => GetProductsUseCase(sl<ProductRepository>()),
  );
  sl.registerLazySingleton(
    () => GetProductByIdUseCase(sl<ProductRepository>()),
  );

  sl.registerFactory(
    () => HomeBloc(getProductsUseCase: sl<GetProductsUseCase>()),
  );
  sl.registerFactory(
    () => DetailBloc(getProductByIdUseCase: sl<GetProductByIdUseCase>()),
  );
}
