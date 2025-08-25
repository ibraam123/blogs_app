import 'package:blogs_app/core/common/widgets/loader.dart';
import 'package:blogs_app/core/utils/show_sncakbar.dart';
import 'package:blogs_app/features/blog/presentation/widgets/blog_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routes.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../cubits/blog_cubit.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    context.read<BlogCubit>().getAllBlogs();
  }
  final List<Color> colors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.yellow,
    Colors.orange,
    Colors.purple,
    Colors.pink,
    Colors.teal,
    Colors.indigo,
    Colors.brown,
    Colors.grey,
    Colors.cyan,
  ];
  Color getRandomColorByIndex(int index){
    return colors[index % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text("Blogs App"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () async {
              final result = await GoRouter.of(context).push(AppRouter.addBlog);
              if (result == true) {
                context.read<BlogCubit>().getAllBlogs();
              }
            },
            icon: Icon(CupertinoIcons.add_circled),
          ),
          IconButton(
            onPressed: () async {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text("Logout"),
                    content: const Text("Are you sure you want to logout?"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text("Cancel"),
                      ),
                      TextButton(
                        onPressed: () async {
                          await context.read<AuthCubit>().logout();
                          Navigator.pop(context);
                          context.go(AppRouter.login);
                        },
                        child: const Text("Logout"),
                      ),
                    ],
                  );
                  },
                );
            },
            icon: const Icon(CupertinoIcons.power),
          ),
        ],
      ),
      body: BlocConsumer<BlogCubit, BlogState>(
        listener: (context, state) {
          if (state is BlogFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
          if (state is BlogDisplaySuccess) {
            showSnackBar(
              context,
              "Blogs fetched successfully numbers : ${state.blogs.length}",
            );
          }
        },
        builder: (context, state) {
          if (state is BlogLoading) {
            return const Loader();
          }
          if (state is BlogDisplaySuccess) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView.builder(
                itemCount: state.blogs.length,
                itemBuilder: (context, index) {
                  return BlogCard(
                    blog: state.blogs[index],
                    color: getRandomColorByIndex(index),
                  );
                },
              ),
            );
          }
          return Center(
            child: Text(
              "Something went wrong",
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          );
        },
      ),
    );
  }
}
