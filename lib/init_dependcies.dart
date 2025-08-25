// Import necessary packages and files.
// These imports bring in functionalities for authentication, dependency injection, and Supabase integration.
import 'package:blogs_app/features/auth/data/repositories/auth_repopsitory_impl.dart';
import 'package:blogs_app/features/blog/data/repositories/blog_repository_impl.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Import application-specific secrets, data sources, repositories, use cases, and presentation layer components.
import 'core/common/cubits/app_user_cubit.dart';
import 'core/secrets/app_secret.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/domain/repository/auth_repository.dart';
import 'features/auth/domain/usecases/current_user.dart';
import 'features/auth/domain/usecases/user_log_in_case.dart';
import 'features/auth/domain/usecases/user_log_out.dart';
import 'features/auth/domain/usecases/user_sign_up_case.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/blog/data/datasources/blog_remote_data_source.dart';
import 'features/blog/domain/repositories/blog_repositpry.dart';
import 'features/blog/domain/usecases/get_all_blogs.dart';
import 'features/blog/domain/usecases/upload_blog.dart';
import 'features/blog/presentation/cubits/blog_cubit.dart';

// Initialize the GetIt service locator.
// GetIt is a simple service locator for Dart and Flutter projects with some additional goodies highly inspired by Splat.
// It can be used to locate services and view models.
final GetIt serviceLocator = GetIt.instance;

// Asynchronous function to initialize all dependencies.
// This function is typically called at the start of the application.
Future<void> initDependencies() async {
  // Initialize authentication-related dependencies.
  _initAuth();
  _initCubit();

  // Initialize Supabase.
  // Supabase is an open-source Firebase alternative. It provides a backend-as-a-service.
  // We initialize it with the URL and anonymous key stored in AppSecret.
  final supabase = await Supabase.initialize(
    url: AppSecret.supabaseUrl,
    anonKey: AppSecret.anonKey,
  );

  // Register the Supabase client as a lazy singleton in the service locator.
  // A lazy singleton means the instance is created only when it's first requested.
  // Subsequent requests will return the same instance.
  serviceLocator.registerLazySingleton(() => supabase.client);
}

// Private helper function to initialize authentication-related dependencies.
void _initAuth() {
  // Register AuthRemoteDataSource implementation.
  // `registerFactory` means a new instance is created every time it's requested.
  // It depends on the Supabase client, which is resolved by `serviceLocator()`.
  serviceLocator.registerFactory<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(serviceLocator()),
  );

  // Register AuthRepository implementation.
  // It depends on AuthRemoteDataSource.
  serviceLocator.registerFactory<AuthRepository>(
    () => AuthRepositoryImpl(serviceLocator()),
  );

  // Register UserSignUp use case.
  // It depends on AuthRepository.
  serviceLocator.registerFactory<UserSignUp>(
    () => UserSignUp(authRepository: serviceLocator()),
  );
  serviceLocator.registerFactory<UserLogIn>(
    () => UserLogIn(authRepository: serviceLocator()),
  );
  serviceLocator.registerFactory<CurrentUser>(
    () => CurrentUser(serviceLocator()),
  );
  // Register AppUserCubit as a lazy singleton.
  serviceLocator.registerLazySingleton<AppUserCubit>(() => AppUserCubit());

  serviceLocator.registerFactory<UserLogout>(
    () => UserLogout(serviceLocator()),
  );

  // Register AuthCubit as a lazy singleton.
  // It depends on UserSignUp (which is implicitly resolved by `serviceLocator()` when AuthCubit needs it).
  serviceLocator.registerLazySingleton<AuthCubit>(
    () => AuthCubit(
      userSignUp: serviceLocator(),
      userLogIn: serviceLocator(),
      currentUser: serviceLocator(),
      appUserCubit: serviceLocator(),
      userLogOut: serviceLocator(),
    ),
  );
}

void _initCubit() {
  // Register BlogCubit as a lazy singleton.
  // It depends on UploadBlog (which is implicitly resolved by `serviceLocator()` when BlogCubit needs it).
  serviceLocator.registerLazySingleton<BlogCubit>(
    () => BlogCubit(serviceLocator() , serviceLocator()),
  );

  serviceLocator.registerFactory<BlogRemoteDataSource>(
    () => BlogRemoteDataSourceImpl( supabaseClient: serviceLocator(),),
  );
  serviceLocator.registerFactory<BlogRepository>(
    () => BlogRepositoryImpl(serviceLocator()),
  );
  serviceLocator.registerFactory<UploadBlog>(
    () => UploadBlog(serviceLocator()),
  );
  serviceLocator.registerFactory<GetAllBlogs>(
    () => GetAllBlogs(serviceLocator()),
  );

}
