import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../utils/colors.dart';

class ProductivityInputCard extends StatelessWidget {
  final double productivityScore;
  final ValueChanged<double> onChanged;

  const ProductivityInputCard({
    super.key,
    required this.productivityScore,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            productivityScore.toStringAsFixed(1),
            style: GoogleFonts.poppins(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: secondaryPurple,
            ),
          ),
          Text(
            'Skala 1-10',
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.white.withOpacity(0.7),
            ),
          ),
          Slider(
            value: productivityScore,
            min: 1,
            max: 10,
            divisions: 18,
            activeColor: secondaryPurple,
            inactiveColor: Colors.white.withOpacity(0.2),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
