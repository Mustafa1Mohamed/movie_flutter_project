import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:movie_flutter_project/cubits/favourite/favourite_cubit.dart';
import 'package:movie_flutter_project/cubits/theme/cubit/theme_cubit.dart';
import 'package:movie_flutter_project/presentation/screens/home/widgets/movie_popular.dart';

class Favourite extends StatelessWidget {
  const Favourite({super.key});

  @override
  Widget build(BuildContext context) {
    final themme=context.read<ThemeCubit>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor:themme.isDark?Colors.black: Colors.white,
        title: BlocBuilder<ThemeCubit, ThemeData>(
          builder: (context, state) {
            return  Text(
              'Favourites',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25,
              color: themme.isDark?Colors.white:Colors.black),
            );
          },
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<FavouriteCubit, FavouriteState>(
        builder: (context, state) {
          if (state is FavouriteUpdated) {
            if (state.favourites.isEmpty) {
              return const Center(
                child: Text(
                  'No favourites yet',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                  ),
                ),
              );
            }

            return Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: ListView.separated(
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 15),
                itemCount: state.favourites.length,
                itemBuilder: (context, index) {
                  final movie = state.favourites[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Bounceable(
                      onTap: () => Navigator.pushNamed(
                        context,
                        '/details',
                        arguments: movie.id,
                      ),
                      child: MoviePopular(
                        poster:
                            'https://image.tmdb.org/t/p/w500${movie.posterPath}',
                        title: movie.title,
                        overview: movie.overview,
                        width: double.infinity,
                        height: 263,
                      ),
                    ),
                  );
                },
              ),
            );
          }

          return const Center(
            child: Text(
              'No favourites yet!',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 25,
              ),
            ),
          );
        },
      ),
    );
  }
}
