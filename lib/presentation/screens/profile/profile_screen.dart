import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_flutter_project/core/cache/cache_helper.dart';
import 'package:movie_flutter_project/cubits/theme/cubit/theme_cubit.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic> currentUser = {};
  getUserInfo() async {
    final userJson = await CacheHelper.getCurrentUser(key: 'currentUser');
    if (userJson != null) {
      try {
        final decoded = jsonDecode(userJson);
        if (decoded is Map<String, dynamic>) {
          setState(() {
            currentUser = decoded;
          });
        } else if (decoded is List && decoded.isNotEmpty) {
          setState(() {
            currentUser = Map<String, dynamic>.from(decoded.last);
          });
        }
      } catch (e) {
        print("Error decoding currentUser: $e");
      }
    }
  }
  @override
  void initState() {
    super.initState();
    getUserInfo();
  }
  @override
  Widget build(BuildContext context) {
    final themeCubit = context.read<ThemeCubit>();
    
    return Scaffold(
      body: BlocBuilder<ThemeCubit, ThemeData>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                const SizedBox(height: 30),
                const Text(
                  'Profile',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                ),
                const SizedBox(height: 30),
                CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(
                    'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
                  ),
                ),
                const SizedBox(height: 30),
                 Text(
                  '${currentUser['name'] ?? 'Guest'}',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                ),
                 Text(
                  '${currentUser['email'] ?? ''}',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.grey),
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Theme Mode',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),
                    Switch(
                      value: themeCubit.isDark,
                      onChanged: (context) => {themeCubit.toggleTheme()},
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Logout',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => {
                        CacheHelper.removeCurrentUser(key: 'currentUser').then(
                          (value) => Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/login',
                            (route) => false,
                          ),
                        ),
                      },
                      icon: const Icon(Icons.logout, color: Colors.red),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
