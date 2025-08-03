import 'package:flutter/material.dart';

class CommonTryOn extends StatelessWidget {
  final String imagePath;
  final VoidCallback onTap;

  const CommonTryOn({super.key, required this.imagePath, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          /// TODO : 21-02-25 my add code remove
          color: Colors.white.withOpacity(0.4),
          // color: Colors.white.withValues(alpha: 0.4),
          shape: BoxShape.circle,
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(imagePath, fit: BoxFit.contain),
        ),
      ),
    );
  }
}
