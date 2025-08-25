import 'package:blogs_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/routes.dart';
import 'core/theme.dart';
import 'features/blog/presentation/cubits/blog_cubit.dart';
import 'init_dependcies.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => serviceLocator<AuthCubit>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<BlogCubit>(),
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    // Call getCurrentUser after a slight delay to ensure everything is initialized
    Future.delayed(Duration.zero, () {
      context.read<AuthCubit>().getCurrentUser();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          theme: AppTheme.darkThemeMode,
          debugShowCheckedModeBanner: false,
          title: 'Blogs App',
          routerConfig: AppRouter.router,
        );
      },
    );
  }
}




