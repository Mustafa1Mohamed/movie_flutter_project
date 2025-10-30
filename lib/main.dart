import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_flutter_project/core/cache/cache_helper.dart';
import 'package:movie_flutter_project/core/routes.dart';
import 'package:movie_flutter_project/cubits/favourite/favourite_cubit.dart';
import 'package:movie_flutter_project/cubits/movie/movie_cubit.dart';
import 'package:movie_flutter_project/cubits/theme/cubit/theme_cubit.dart';
import 'package:movie_flutter_project/presentation/screens/details/details_page.dart';
import 'package:movie_flutter_project/presentation/screens/favourite/favourite.dart';
import 'package:movie_flutter_project/presentation/screens/home/home.dart';
import 'package:movie_flutter_project/presentation/screens/login/login_screen.dart';
import 'package:movie_flutter_project/presentation/screens/opening_screen/opening_screen.dart';
import 'package:movie_flutter_project/presentation/screens/register/register_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => MovieCubit()),
        BlocProvider(create: (context) => FavouriteCubit()),
        BlocProvider(create: (context) => ThemeCubit()),
      ],
      child: const MyApp(),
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
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeData>(
      builder: (context, theme) {
        return MaterialApp(
          theme: theme,
          routes: {
            Routes.login: (context) => LoginScreen(),
            Routes.register: (context) => RegisterScreen(),
            Routes.details: (context) => BlocProvider.value(
              value: BlocProvider.of<FavouriteCubit>(context),
              child: DetailsPage(),
            ),
            Routes.favourite: (context) => BlocProvider.value(
              value: BlocProvider.of<FavouriteCubit>(context),
              child: Favourite(),
            ),
            Routes.home: (context) => Home(),
          },
          debugShowCheckedModeBanner: false,
          home: FutureBuilder<bool>(
            future: getUserInfo(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const OpeningScreen(); // splash/loading
              }

              if (snapshot.data == true) {
                return const Home();
              } else {
                return const OpeningScreen();
              }
            },
          ),
        );
      },
    );
  }

  Future<bool> getUserInfo() async {
    final userJson = await CacheHelper.getCurrentUser(key: 'currentUser');
    return userJson != null;
  }
}
