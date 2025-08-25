import 'package:blogs_app/features/auth/data/models/user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


abstract interface class AuthRemoteDataSource {
  Session? get current;
  Future<UserModel> loginWithEmailAndPassword({
    required String email,
    required String password,
  });
  Future<UserModel> signupWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  });
  Future<void> logout();
  Future<UserModel?> getCurrentUserData();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient supabaseClient;
  AuthRemoteDataSourceImpl(this.supabaseClient);

  @override
  Future<UserModel> signupWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseClient.auth.signUp(
        email: email,
        password: password,
        data: {'name': name},
      );
      if (response.user == null) {
        throw Exception('User is null!'); // ✅ Throw regular Exception, not ServerFailure
      }
      return UserModel.fromJson(response.user!.toJson());
    } catch (e) {
      rethrow; // ✅ Let the error bubble up instead of converting to ServerFailure
    }
  }

  @override
  Future<UserModel> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseClient.auth.signInWithPassword(
        email: email,
        password: password,
      );
      if (response.user == null) {
        throw Exception('User is null!'); // ✅ Throw regular Exception
      }
      return UserModel.fromJson(response.user!.toJson());
    } catch (e) {
      rethrow; // ✅ Let the error bubble up
    }
  }

  @override
  Session? get current => supabaseClient.auth.currentSession;

  @override
  Future<UserModel?> getCurrentUserData() async {
    try {
      if (current != null) {
        final userData = await supabaseClient
            .from("profiles")
            .select()
            .eq("id", current!.user.id)
            .single();
        return UserModel.fromJson(userData);
      }
      return null;
    } catch (e) {
      rethrow; // ✅ Let the error bubble up
    }
  }

  @override
  Future<void> logout() async {
    await supabaseClient.auth.signOut();
  }
}