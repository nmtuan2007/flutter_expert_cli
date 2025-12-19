import 'package:fpdart/fpdart.dart';
import 'package:{{project_name.snakeCase()}}/core/errors/failures.dart';
import 'package:{{project_name.snakeCase()}}/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> login(String email, String password);
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, UserEntity?>> getCurrentUser();
}
