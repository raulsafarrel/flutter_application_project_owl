import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/result/prediction_card.dart';
import '../widgets/result/productivity_chart.dart';
import '../widgets/result/recommendation_card.dart';

class ResultPage extends StatelessWidget {
  final double sleepHours;
  final double productivityScore;

  const ResultPage({
    super.key,
    required this.sleepHours,
    required this.productivityScore,
  });

  @override
  Widget build(BuildContext context) {
    // Simulasi hasil prediksi dari model ML
    final double predictedProductivity =
        (sleepHours * 1.1) - (Random().nextDouble() * 1.5) + 1;
    final String recommendation = sleepHours < 7
        ? "Durasi tidurmu kurang dari 7 jam. Cobalah tidur lebih awal malam ini untuk meningkatkan fokus dan energimu besok!"
        : "Pola tidurmu sudah cukup baik! Pertahankan kebiasaan ini untuk menjaga produktivitas tetap optimal.";

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hasil Analisis'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Prediksi Produktivitas',
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Berdasarkan data tidur ${sleepHours.toStringAsFixed(1)} jam',
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 24),
            PredictionCard(prediction: predictedProductivity),
            const SizedBox(height: 32),
            const ProductivityChart(),
            const SizedBox(height: 32),
            RecommendationCard(recommendation: recommendation),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white.withOpacity(0.1),
                ),
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Kembali ke Home'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
