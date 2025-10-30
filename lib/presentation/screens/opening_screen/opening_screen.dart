import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:movie_flutter_project/core/routes.dart';
import 'package:movie_flutter_project/presentation/widgets/custom_button.dart';

class OpeningScreen extends StatelessWidget {
  const OpeningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SizedBox(
        height: size.height,
        child: Stack(
          children: [
            // Background Movie Image
            Container(
              height: size.height * 0.8,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/spider.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Top gradient overlay
            RotatedBox(
              quarterTurns: 2,
              child: Container(
                height: size.height * 0.4,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Colors.black, Colors.transparent],
                  ),
                ),
              ),
            ),

            // App Title
            Positioned(
              top: 64,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    'Movi',
                    style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'e+',
                    style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.w700,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),

            // Bottom gradient overlay
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: size.height * 0.4,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Colors.black, Colors.black, Colors.transparent],
                  ),
                ),
              ),
            ),

            // Description text
            Positioned(
              bottom: size.height * 0.3,
              left: 20,
              right: 20,
              child: const Text(
                'Watch your favourite movie or series on only one platform. You can watch it anytime and anywhere.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff706E6E),
                ),
              ),
            ),

            // Sign In Button
            Positioned(
              bottom: size.height * 0.18,
              left: 20,
              right: 20,
              child: CustomButton(
                onTap: () => Navigator.pushNamed(context, Routes.login),
                color: Colors.red,
                child: const Text(
                  'Sign in',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            // Google sign in button
            Positioned(
              bottom: size.height * 0.08,
              left: 20,
              right: 20,
              child: CustomButton(
                color: const Color(0xff2B2A2A),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/images/google_logo.svg',
                      height: 28,
                      width: 28,
                    ),
                    const SizedBox(width: 15),
                    const Text(
                      'Continue with Google',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
