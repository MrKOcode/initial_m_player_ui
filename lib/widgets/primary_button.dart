import 'package:flutter/material.dart';

class PrimaryIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final bool isPrimary;

  const PrimaryIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.isPrimary = false,
  });


  @override
  Widget build(BuildContext context) {
    final baseColor= isPrimary ? const Color.fromARGB(255, 25, 76, 214) : const Color.fromARGB(255, 60, 86, 235);

    return InkWell(
      borderRadius: BorderRadius.circular(32),
      onTap: onPressed,
      child: Container(
        width: isPrimary ? 64 : 52,
        height: isPrimary ? 64 : 52,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [
              baseColor,
              baseColor.withOpacity(0.7),
            ],
            begin : Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: baseColor.withOpacity(0.6),
              offset: const Offset(0, 4),
              blurRadius: 8,
            ),
          ],
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: isPrimary ? 32 : 24,
        ),
      ),
    );
  }
}
