import 'package:blogs_app/core/errors.dart';
import 'package:blogs_app/core/usecases/use_cases.dart';
import 'package:blogs_app/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';
import '../../../../core/entities/user_entity.dart';


class UserLogIn implements UseCase<User, UserLogInParams> {
  final AuthRepository authRepository;

  UserLogIn({required this.authRepository});

  @override
  Future<Either<Failure, User>> call(UserLogInParams params) async {
    return await authRepository.loginWithEmailAndPassword(
      email: params.email,
      password: params.password,
    );
  }
}

class UserLogInParams {
  final String email;
  final String password;

  UserLogInParams({
    required this.email,
    required this.password,
  });
}
