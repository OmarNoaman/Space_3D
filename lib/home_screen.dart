import 'package:flutter/material.dart';
import 'planet_model.dart';
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.75);
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text("Explore", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            const Spacer(),
            SizedBox(
              height: 300,
              child: PageView.builder(
                controller: _pageController,
                itemCount: planetsList.length,
                onPageChanged: (index) => setState(() => _currentIndex = index),
                itemBuilder: (context, index) {
                  return AnimatedScale(
                    scale: _currentIndex == index ? 1.0 : 0.7,
                    duration: const Duration(milliseconds: 300),
                    child: Image.asset(planetsList[index].image),
                  );
                },
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _navBtn(Icons.arrow_back, () => _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.ease)),
                  Text(planetsList[_currentIndex].name, style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                  _navBtn(Icons.arrow_forward, () => _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.ease)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE5403D), minimumSize: const Size(double.infinity, 60)),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsScreen(planet: planetsList[_currentIndex]))),
                child: Text("Explore ${planetsList[_currentIndex].name}"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _navBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: const BoxDecoration(color: Color(0xFFE5403D), shape: BoxShape.circle),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }
}