import 'package:borderinner/Futures/home/widgets/carousel_indicator.dart';
import 'package:borderinner/Futures/home/widgets/custom_nav_bar.dart';
import 'package:borderinner/Futures/home/widgets/home_header.dart';
import 'package:borderinner/Futures/home/widgets/pokemon_card.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      extendBody: true,
      body: Column(
        children: [
          const HomeHeader(),
          const Spacer(),
          SizedBox(
            height: height / 1.4,
            width: double.infinity,
            child: Stack(
              children: [
                _buildGoldenBackground(height),
                const PokemonCard(),
                CarouselIndicator(selectedIndex: _selectedIndex),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: _selectedIndex,
        onItemTapped: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }

  Widget _buildGoldenBackground(double height) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      top: height * 0.2,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.amberAccent.withOpacity(0.9),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
      ),
    );
  }
}
