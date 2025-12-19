import 'dart:convert';
import 'package:fpdart/fpdart.dart';
import 'package:{{project_name.snakeCase()}}/core/errors/failures.dart';
import 'package:{{project_name.snakeCase()}}/features/auth/domain/entities/user_entity.dart';
import 'package:{{project_name.snakeCase()}}/features/auth/domain/repositories/auth_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockAuthRepository implements AuthRepository {
  final SharedPreferences _prefs;
  static const _userKey = 'auth_user_session';

  MockAuthRepository(this._prefs);

  @override
  Future<Either<Failure, UserEntity>> login(
    String email,
    String password,
  ) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate delay
    if (password == 'password') {
      final user = UserEntity(id: '1', email: email, name: 'Test User');
      await _prefs.setString(_userKey, jsonEncode(user.toJson()));
      return Right(user);
    }
    return const Left(ServerFailure('Invalid credentials'));
  }

  @override
  Future<Either<Failure, void>> logout() async {
    await _prefs.remove(_userKey);
    return const Right(null);
  }

  @override
  Future<Either<Failure, UserEntity?>> getCurrentUser() async {
    final jsonStr = _prefs.getString(_userKey);
    if (jsonStr != null) {
      return Right(UserEntity.fromJson(jsonDecode(jsonStr)));
    }
    return const Right(null);
  }
}
