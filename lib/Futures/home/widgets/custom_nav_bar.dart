import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          height: 70,
          decoration: BoxShadowContainerStyles.mainNavBar,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(index: 0, title: 'Inicio', icon: Icons.home),
              _navItem(index: 1, title: 'Pokédex', icon: Icons.catching_pokemon),
              _navItem(index: 2, title: 'Favoritos', icon: Icons.favorite),
              _navItem(index: 3, title: 'Perfil', icon: Icons.person),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem({
    required int index,
    required String title,
    required IconData icon,
  }) {
    final isActive = selectedIndex == index;
    return GestureDetector(
      onTap: () => onItemTapped(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutBack,
        height: isActive ? 58 : 48,
        width: isActive ? 58 : 48,
        decoration: BoxShadowContainerStyles.navItem(isActive),
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (isActive)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.white.withOpacity(0.4),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            Icon(icon, color: Colors.white, size: isActive ? 28 : 24),
          ],
        ),
      ),
    );
  }
}

class BoxShadowContainerStyles {
  static BoxDecoration get mainNavBar => BoxDecoration(
        color: Colors.amberAccent,
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 15,
            spreadRadius: 2,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: Colors.white.withOpacity(0.8),
            blurRadius: 10,
            spreadRadius: -5,
            offset: const Offset(0, -4),
          ),
        ],
      );

  static BoxDecoration navItem(bool isActive) => BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isActive
              ? [Colors.red.shade400, Colors.red.shade800, Colors.red.shade900]
              : [Colors.grey.shade800, Colors.black],
        ),
        boxShadow: [
          BoxShadow(
            color: isActive
                ? Colors.red.withOpacity(0.4)
                : Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: isActive ? Colors.white.withOpacity(0.6) : Colors.transparent,
          width: isActive ? 2 : 0,
        ),
      );
}
