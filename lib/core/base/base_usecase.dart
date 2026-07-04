import 'package:dartz/dartz.dart';
import 'package:control_work1_month5/core/failure.dart';

abstract class BaseUseCase<Params, Result> {
  Future<Either<Failure, Result>> call(Params params);
}

class NoParams {
  const NoParams();
}
