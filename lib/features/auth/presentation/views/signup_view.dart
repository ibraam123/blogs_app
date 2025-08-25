import 'package:blogs_app/core/colors.dart';
import 'package:blogs_app/core/common/widgets/loader.dart';
import 'package:blogs_app/core/routes.dart';
import 'package:blogs_app/core/utils/show_sncakbar.dart';
import 'package:blogs_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:blogs_app/features/auth/presentation/widgets/message_second_option.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_text_form_field.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 8.w),
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthFailure) {
              showSnackBar(context, state.message);
            }
            if (state is AuthSuccess) {
              GoRouter.of(context).pushReplacement(AppRouter.home);
            }
          },

          builder: (context, state) {
            if (state is AuthLoading) {
              return const Loader();
            }
            return Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Text(
                      "Sign Up",
                      style: TextStyle(
                        color: AppColors.whiteColor,
                        fontSize: 40.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  CustomTextFormField(
                    hintText: "Name",
                    prefixIcon: Icons.person,
                    controller: _nameController,
                  ),
                  SizedBox(height: 20.h),
                  CustomTextFormField(
                    hintText: "Email",
                    prefixIcon: Icons.email_outlined,
                    controller: _emailController,
                  ),
                  SizedBox(height: 20.h),
                  CustomTextFormField(
                    hintText: "Password",
                    prefixIcon: Icons.lock_outline,
                    obscureText: true,
                    suffixIcon: Icons.visibility_off_outlined,
                    controller: _passwordController,
                  ),
                  SizedBox(height: 20.h),
                  CustomButton(
                    text: "Sign Up",
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        BlocProvider.of<AuthCubit>(context).signup(
                          name: _nameController.text,
                          email: _emailController.text,
                          password: _passwordController.text,
                        );
                      } else {
                        showSnackBar(context, "Please fill all the fields");
                      }
                    },
                  ),
                  SizedBox(height: 10.h),
                  MessageSecondOption(
                    message: "Already have an account?",
                    buttonText: "Sign In",
                    onTap: () {
                      GoRouter.of(context).pushReplacement(AppRouter.login);
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
