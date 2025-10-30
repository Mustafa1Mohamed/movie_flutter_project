import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:movie_flutter_project/core/cache/cache_helper.dart';
import 'package:movie_flutter_project/core/routes.dart';
import 'package:movie_flutter_project/cubits/movie/movie_cubit.dart';
import 'package:movie_flutter_project/cubits/theme/cubit/theme_cubit.dart';
import 'package:movie_flutter_project/presentation/screens/home/widgets/movie_popular.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TextEditingController searchController;
  late MovieCubit searchCubit;
  bool isSearching = false;
  Map<String, dynamic>? currentUser;
  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
    searchCubit = MovieCubit();
    _loadCurrentUser();
  }

  @override
  void dispose() {
    searchController.dispose();
    searchCubit.close();
    super.dispose();
  }

  Future<void> _loadCurrentUser() async {
    final userJson = await CacheHelper.getCurrentUser(key: 'currentUser');
    if (userJson != null) {
      try {
        final decoded = jsonDecode(userJson);

        if (decoded is Map<String, dynamic>) {
          setState(() {
            currentUser = decoded;
            print("current user: $currentUser");
          });
        } else if (decoded is List && decoded.isNotEmpty) {
          setState(() {
            currentUser = Map<String, dynamic>.from(decoded.last);
          });
        } else {
          print("Invalid currentUser format");
        }
      } catch (e) {
        print("Error decoding currentUser: $e");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 17.0),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 35),
              _buildSearchBar(),
              const SizedBox(height: 25),
              isSearching
                  ? _buildSearchResults()
                  : _buildMovieSections(searchController),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final userName = currentUser?['name'] ?? 'Guest';
    final userEmail = currentUser?['email'] ?? '';
    return Column(
      children: [
        const SizedBox(height: 62),
        Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundImage: NetworkImage(
                'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello, $userName',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Enjoy your favourite movies',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            const Spacer(),
            IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
          ],
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return BlocBuilder<ThemeCubit, ThemeData>(
      builder: (context, state) {
        final themme=context.read<ThemeCubit>();
        return TextField(
          controller: searchController,
          decoration: InputDecoration(
            hintText: 'Search Movies...',
            hintStyle: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 20,
              color: Color(0xff706E6E),
            ),
            prefixIcon: const Padding(
              padding: EdgeInsets.only(left: 30.0),
              child: Icon(Icons.search, color: Colors.black),
            ),
            suffixIcon: isSearching
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      searchController.clear();
                      setState(() {
                        isSearching = false;
                      });
                    },
                  )
                : null,
            filled: true,
            fillColor: themme.isDark?Colors.grey.shade800: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
          ),
          onChanged: (value) {
            if (value.isNotEmpty) {
              setState(() {
                isSearching = true;
              });
              searchCubit.searchMovies(value);
            } else {
              setState(() {
                isSearching = false;
              });
            }
          },
        );
      },
    );
  }

  Widget _buildSearchResults() {
    return BlocBuilder<MovieCubit, MovieState>(
      bloc: searchCubit,
      builder: (context, state) {
        if (state is MovieLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is MovieError) {
          return const SizedBox.shrink();
        }

        if (state is MovieLoaded) {
          if (state.movies.isEmpty) {
            return const SizedBox.shrink();
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Search Results (${state.movies.length})',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 26),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.6,
                child: ListView.separated(
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 20),
                  scrollDirection: Axis.vertical,
                  physics: const BouncingScrollPhysics(),
                  itemCount: state.movies.length,
                  itemBuilder: (context, index) => Bounceable(
                    onTap: () => Navigator.pushNamed(
                      context,
                      Routes.details,
                      arguments: state.movies[index].id,
                    ),
                    child: MoviePopular(
                      width: double.infinity,
                      height: 263,
                      radious: 20,
                      poster:
                          'https://image.tmdb.org/t/p/w500${state.movies[index].posterPath}',
                      title: state.movies[index].title,
                      overview: state.movies[index].overview,
                    ),
                  ),
                ),
              ),
            ],
          );
        }

        // Default empty state
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildMovieSections(TextEditingController searchController) {
    return Column(
      children: [
        _buildMovieSection(
          title: 'Popular Movies',
          cubitCallback: (cubit) =>
              cubit.getPopularMovies(search: searchController.text),
          builder: (state) => _buildMoviesList(state, 177, 263, 20),
          height: 260,
        ),
        const SizedBox(height: 20),
        _buildMovieSection(
          title: 'Top Rated Movies',
          cubitCallback: (cubit) => cubit.getTopRatedMovies(),
          builder: (state) => _buildMoviesList(state, 138, 139, 0),
          height: 220,
        ),
        const SizedBox(height: 20),
        _buildMovieSection(
          title: 'Upcoming Movies',
          cubitCallback: (cubit) => cubit.getUpcomingMovies(),
          builder: (state) => _buildMoviesList(state, 138, 139, 0),
          height: 230,
        ),
      ],
    );
  }

  Widget _buildMovieSection({
    required String title,
    required Function(MovieCubit) cubitCallback,
    required Widget Function(MovieLoaded) builder,
    required double height,
  }) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 20),
            ),
          ],
        ),
        const SizedBox(height: 26),
        BlocProvider(
          create: (context) {
            final cubit = MovieCubit();
            cubitCallback(cubit);
            return cubit;
          },
          child: SizedBox(
            height: height,
            child: BlocBuilder<MovieCubit, MovieState>(
              builder: (context, state) {
                if (state is MovieLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is MovieLoaded) {
                  return builder(state);
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMoviesList(
    MovieLoaded state,
    double height,
    double width,
    double radious,
  ) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      separatorBuilder: (context, index) => const SizedBox(width: 20),
      itemCount: state.movies.length,
      itemBuilder: (context, index) => Bounceable(
        onTap: () => Navigator.pushNamed(
          context,
          Routes.details,
          arguments: state.movies[index].id,
        ),
        child: MoviePopular(
          width: width,
          height: height,
          radious: radious,
          poster:
              'https://image.tmdb.org/t/p/w500${state.movies[index].posterPath}',
          title: state.movies[index].title.length > 14
              ? '${state.movies[index].title.substring(0, 14)}...'
              : state.movies[index].title,
          overview: state.movies[index].overview.length > 14
              ? '${state.movies[index].overview.substring(0, 14)}...'
              : state.movies[index].overview,
        ),
      ),
    );
  }
}
