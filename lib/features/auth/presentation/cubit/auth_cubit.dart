import 'package:bloc/bloc.dart';
import 'package:blogs_app/core/common/cubits/app_user_cubit.dart';
import 'package:blogs_app/features/auth/domain/usecases/user_log_out.dart';
import '../../../../core/entities/user_entity.dart';
import 'package:blogs_app/features/auth/domain/usecases/current_user.dart';
import 'package:blogs_app/features/auth/domain/usecases/user_log_in_case.dart';
import 'package:blogs_app/features/auth/domain/usecases/user_sign_up_case.dart';
import 'package:meta/meta.dart';

import '../../../../core/usecases/use_cases.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final UserSignUp userSignUp;
  final UserLogIn userLogIn;
  final CurrentUser currentUser;
  final UserLogout userLogOut;
  final AppUserCubit appUserCubit;

  AuthCubit({
    required this.userSignUp,
    required this.userLogIn,
    required this.currentUser,
    required this.userLogOut,
    required this.appUserCubit,
  }) : super(AuthInitial());

  /// 🔹 Helper to update user globally + emit success state
  void _emitAuthSuccess(user) {
    appUserCubit.updateUser(user);
    emit(AuthSuccess(user));
  }

  Future<void> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    final response = await userSignUp(
      UserSignUpParams(name: name, email: email, password: password),
    );
    response.fold(
          (failure) => emit(AuthFailure(failure.message)),
          (user) => _emitAuthSuccess(user),
    );
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    try {
      emit(AuthLoading());

      final response = await userLogIn(
        UserLogInParams(email: email, password: password),
      );


      response.fold(
            (failure) {
          emit(AuthFailure(failure.message));
        },
            (user) {
          _emitAuthSuccess(user);
        },
      );
    } catch (e) {
      emit(AuthFailure('Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> getCurrentUser() async {
    emit(AuthLoading());
    final response = await currentUser(NoParams());
    response.fold(
          (failure) => emit(AuthFailure(failure.message)),
          (user) => _emitAuthSuccess(user),
    );
  }

  Future<void> logout() async {
    emit(AuthLoading());

    final response = await userLogOut(NoParams());

    response.fold(
          (failure) {
        emit(AuthFailure(failure.message));
      },
          (_) {
        // ✅ Clear global user state
        appUserCubit.updateUser(null);

        // ✅ Emit logged-out state
        emit(AuthLogOut());
      },
    );
  }
}
