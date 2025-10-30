import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:movie_flutter_project/core/cache/cache_helper.dart';
import 'package:movie_flutter_project/presentation/widgets/custom_button.dart';
import 'package:movie_flutter_project/presentation/widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool obsecure = true;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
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
                          controller: emailController,
                          hint: 'Email',
                        ),
                        const SizedBox(height: 20),

                        CustomTextField(
                          obscureText: obsecure,
                          controller: passwordController,
                          hint: 'Password',
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                obsecure = !obsecure;
                              });
                            },
                            icon: Icon(
                              obsecure
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            const Text(
                              'Don\'t have an account?',
                              style: TextStyle(color: Colors.white),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamed(context, '/register');
                              },
                              child: const Text(
                                'Sign up',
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
                              Map<String, dynamic> user = users.firstWhere(
                                (user) => user['email'] == emailController.text,
                              );
                              final exists = users.any(
                                (user) =>
                                    user['email'] == emailController.text &&
                                    user['password'] == passwordController.text,
                              );
                              if (exists) {
                                await CacheHelper.setCurrentUser(
                                  key: 'currentUser',
                                  value: jsonEncode(user),
                                );
                                Navigator.pushNamed(context, '/home');
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('User not found'),
                                  ),
                                );
                              }
                            }
                          },
                          color: Colors.red,
                          height: 50,
                          child: Text(
                            'Login',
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
