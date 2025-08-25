
import 'package:blogs_app/core/errors.dart';
import 'package:fpdart/fpdart.dart';
import '../../../../core/entities/user_entity.dart';
import '../../domain/repository/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;
  const AuthRepositoryImpl(this.authRemoteDataSource);

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    try {
      final user = await authRemoteDataSource.getCurrentUserData();
      if (user == null) {
        return left(ServerFailure("User not logged in!"));
      }
      return right(user);
    } catch (e) {
      return left(ServerFailure.fromAuthError(e)); // ✅ Use fromAuthError
    }
  }

  @override
  Future<Either<Failure, User>> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    return _getAuthUser(
          () async => await authRemoteDataSource.loginWithEmailAndPassword(
        email: email,
        password: password,
      ),
    );
  }

  @override
  Future<Either<Failure, User>> signupWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    return _getAuthUser(
          () async => await authRemoteDataSource.signupWithEmailAndPassword(
        name: name,
        email: email,
        password: password,
      ),
    );
  }

  Future<Either<Failure, User>> _getAuthUser(Future<UserModel> Function() fn) async {
    try {
      final user = await fn();
      return right(user);
    } catch (e, stackTrace) {
      return left(ServerFailure.fromAuthError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    try {
      await authRemoteDataSource.logout();
      return right(
        unit,
      );
    } catch (e) {
      return left(ServerFailure.fromAuthError(e));
    }
  }
}