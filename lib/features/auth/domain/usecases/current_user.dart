
import 'package:blogs_app/core/errors.dart';
import 'package:blogs_app/core/usecases/use_cases.dart';
import 'package:blogs_app/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/src/either.dart';

import '../../../../core/entities/user_entity.dart';

class CurrentUser implements UseCase<User , NoParams >{
  final AuthRepository authRepository;

  CurrentUser(this.authRepository);

  @override
  Future<Either<Failure, User>> call(NoParams params) async {
    return await authRepository.getCurrentUser();
  }

}