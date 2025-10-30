import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:movie_flutter_project/core/cache/cache_helper.dart';
import 'package:movie_flutter_project/presentation/widgets/custom_button.dart';
import 'package:movie_flutter_project/presentation/widgets/custom_text_field.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> formKey = GlobalKey<FormState>();
    TextEditingController nameController = TextEditingController();
    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/spider.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withOpacity(0.2)),
                  ),
                  child: Form(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    key: formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomTextField(
                          controller: nameController,
                          hint: 'Name',
                        ),
                        const SizedBox(height: 20),
                        CustomTextField(
                          controller: emailController,
                          hint: 'Email',
                        ),
                        const SizedBox(height: 20),

                        CustomTextField(
                          controller: passwordController,
                          hint: 'Password',
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            const Text(
                              'Already have an account?',
                              style: TextStyle(color: Colors.white),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text(
                                'Login',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                        CustomButton(
                          onTap: () async {
                            if (formKey.currentState!.validate()) {
                              final usersJson =
                                  await CacheHelper.getUsers(key: 'users') ??
                                  [];
                              final users = usersJson
                                  .map((e) => jsonDecode(e))
                                  .toList();
                              final exists = users.any(
                                (user) => user['email'] == emailController.text,
                              );

                              if (exists) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Email already exists'),
                                  ),
                                );
                              } else {
                                // 4. Add new user
                                final newUser = {
                                  'name': nameController.text,
                                  'email': emailController.text,
                                  'password': passwordController.text,
                                };
                                users.add(newUser);

                                final updatedUsersJson = users
                                    .map((user) => jsonEncode(user))
                                    .toList();

                                await CacheHelper.setUsers(
                                  key: 'users',
                                  value: updatedUsersJson,
                                );
                                await CacheHelper.setCurrentUser(
                                  key: 'currentUser',
                                  value: jsonEncode(
                                    newUser,
                                  ),
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Registration successful!'),
                                  ),
                                );

                                Navigator.pop(context);
                              }
                            }
                          },
                          color: Colors.red,
                          height: 50,
                          child: Text(
                            'Sign Up',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
