import 'package:flutter/material.dart';

class CyberpunkCard extends StatelessWidget {
  const CyberpunkCard({
    super.key,
    required this.child,
    this.title,
    this.borderColor = const Color(0xFF22FFF9),
    this.background = const Color(0xFF11121A),
  });

  final Widget child;
  final String? title;
  final Color borderColor;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: borderColor.withAlpha((0.55 * 255).round()), width: 1.4),
        boxShadow: [
          BoxShadow(
            color: borderColor.withAlpha((0.12 * 255).round()),
            blurRadius: 24,
            spreadRadius: 2,
          ),
        ],
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(
              title!,
              style: TextStyle(
                color: borderColor,
                fontSize: 14,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 12),
          ],
          child,
        ],
      ),
    );
  }
}
