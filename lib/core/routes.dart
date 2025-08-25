import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../features/blog/presentation/views/add_new_blog_view.dart';
import '../features/blog/presentation/views/home_view.dart';
import '../features/auth/presentation/views/login_view.dart';
import '../features/auth/presentation/views/signup_view.dart';

abstract final class AppRouter {
  static const String signup = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String addBlog = '/addBlog';
  static const String blogDetails = '/blogDetails';

  static final GoRouter router = GoRouter(
    initialLocation: signup, // Default starting point
    redirect: (context, state) {
      final user = Supabase.instance.client.auth.currentUser;
      final signedIn = user != null;

      final isAuthRoute = state.matchedLocation == signup || state.matchedLocation == login;
      final isProtectedRoute = state.matchedLocation == home ||
          state.matchedLocation == addBlog ||
          state.matchedLocation.startsWith(blogDetails);

      // If signed in and trying to access an authentication route (signup/login)
      // redirect to home.
      if (signedIn && isAuthRoute) {
        return home;
      }

      // If not signed in and trying to access a protected route
      // redirect to signup.
      if (!signedIn && isProtectedRoute) {
        return signup;
      }

      // No redirect needed.
      return null;
    },
    routes: [
      GoRoute(
        path: signup,
        builder: (context, state) => const SignupView(),
      ),
      GoRoute(
        path: login,
        builder: (context, state) => const SignInView(),
      ),
      GoRoute(
        path: home,
        builder: (context, state) => const HomeView(),
      ),
      GoRoute(
        path: addBlog,
        builder: (context, state) => const AddNewBlogView(),
      ),
    ],
  );
}
