import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movie_flutter_project/cubits/favourite/favourite_cubit.dart';
import 'package:movie_flutter_project/cubits/movie/movie_cubit.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final movieId = ModalRoute.of(context)!.settings.arguments as int;

    return Scaffold(
      body: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => MovieCubit()..getMovieDetails(movieId)),
        ],
        child: BlocBuilder<MovieCubit, MovieState>(
          builder: (context, state) {
            if (state is MovieLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is MovieError) {
              return Center(child: Text(state.message));
            } else if (state is MovieLoaded) {
              final movie = state.movies.first;

              return BlocBuilder<FavouriteCubit, FavouriteState>(
                builder: (context, favState) {
                  final favouriteCubit = context.read<FavouriteCubit>();
                  final isFav = favouriteCubit.isFavourite(movie.id);

                  return SizedBox(
                    width: double.infinity,
                    height: double.infinity,
                    child: SingleChildScrollView(
                      child: Stack(
                        children: [
                          Container(
                            width: double.infinity,
                            height: MediaQuery.of(context).size.height * 0.6,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: NetworkImage(
                                  'https://image.tmdb.org/t/p/w500${movie.posterPath}',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          RotatedBox(
                            quarterTurns: 2,
                            child: Container(
                              width: double.infinity,
                              height: MediaQuery.of(context).size.height,
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [Colors.black, Colors.transparent],
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: MediaQuery.of(context).size.height * 0.55,
                            left: 20,
                            right: 20,
                            child: Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Movie',
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      movie.title.length>14? '${movie.title.substring(0, 14)}...': movie.title,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 25,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                IconButton(
                                  onPressed: () {
                                    favouriteCubit.toggleFavourite(movie);
                                  },
                                  icon: SvgPicture.asset('assets/images/add_to_fav.svg',
                                    colorFilter: isFav?
                                    ColorFilter.mode(
                                      Colors.red, BlendMode.srcIn,):
                                     ColorFilter.mode(
                                      Colors.white,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            top: MediaQuery.of(context).size.height * 0.66,
                            left: 20,
                            right: 20,
                            child: Row(
                              children: [
                                Text(
                                  'Rating: ${movie.voteAverage}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            top: MediaQuery.of(context).size.height * 0.75,
                            left: 20,
                            right: 20,
                            child: Text(
                              movie.overview,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
