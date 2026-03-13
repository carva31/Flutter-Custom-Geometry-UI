import 'package:flutter/material.dart';

class CarouselIndicator extends StatelessWidget {
  final int selectedIndex;
  const CarouselIndicator({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Positioned(
      bottom: height * 0.135,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(4, (index) {
          final isCurrent = selectedIndex == index;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            height: 8,
            width: isCurrent ? 24 : 8,
            decoration: BoxDecoration(
              color: isCurrent ? Colors.red : Colors.white.withOpacity(0.5),
              borderRadius: BorderRadius.circular(4),
              boxShadow: isCurrent
                  ? [
                      BoxShadow(
                        color: Colors.red.withOpacity(0.3),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : [],
            ),
          );
        }),
      ),
    );
  }
}
