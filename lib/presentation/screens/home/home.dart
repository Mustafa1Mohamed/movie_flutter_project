import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movie_flutter_project/presentation/screens/favourite/favourite.dart';
import 'package:movie_flutter_project/presentation/screens/home/home_screen.dart';
import 'package:movie_flutter_project/presentation/screens/profile/profile_screen.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<Widget> pages = [
    const HomeScreen(),
    const Center(child: Text("Watch Page")),
    const Favourite(),
    const ProfileScreen(),
  ];
  int currentIndex = 0;
  PageController pageController = PageController(initialPage: 0);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          children: [
            PageView.builder(
              controller: pageController,
              onPageChanged: (value) {
                setState(() {
                  currentIndex = value;
                });
                
              },
              itemBuilder: (context, index) => pages[index],
              itemCount: pages.length,
            ),
            Positioned(
              bottom: 48,
              left: 30,
              right: 30,
              child: Container(
                height: 75,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.all(Radius.circular(80)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Bounceable(
                      onTap: () {
                        setState(() {
                          currentIndex = 0;
                          pageController.jumpToPage(0);
                        });
                      },
                      child: Icon(Icons.home_outlined, color: currentIndex == 0 ? Colors.white : Colors.white.withOpacity(0.5)),),
                    Bounceable(
                      onTap: () {
                        setState(() {
                          currentIndex = 1;
                          pageController.jumpToPage(1);
                        });
                      },
                      child: Image.asset(
                        'assets/images/OIP.webp',
                        height: 20,
                        width: 20,
                        color: currentIndex == 1 ? Colors.white : null,
                      ),
                    ),
                    Bounceable(
                      onTap: () {
                        setState(() {
                          currentIndex = 2;
                          pageController.jumpToPage(2);
                        });
                      },
                      child: SvgPicture.asset(
                        'assets/images/add_to_fav.svg',
                        height: 20,
                        width: 20,
                        color: currentIndex == 2 ? Colors.white : Colors.white.withOpacity(0.5),
                      ),
                    ),
                    Bounceable(
                      onTap: () {
                        setState(() {
                          currentIndex = 3;
                          pageController.jumpToPage(3);
                        });
                      },
                      child: Icon(Icons.person_2_outlined, color: currentIndex == 3 ? Colors.white : Colors.white.withOpacity(0.5)),),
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
