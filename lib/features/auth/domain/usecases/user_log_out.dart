import 'package:fpdart/fpdart.dart';

import '../../../../core/errors.dart';
import '../../../../core/usecases/use_cases.dart';
import '../repository/auth_repository.dart';

class UserLogout implements UseCase<Unit, NoParams> {
  final AuthRepository repository;
  UserLogout(this.repository);

  @override
  Future<Either<Failure, Unit>> call(NoParams params) async {
    return await repository.logout();
  }
}
