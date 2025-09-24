import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '/utils/colors.dart';
import '../widgets/input/sleep_input_card.dart';
import '../widgets/input/productivity_input_card.dart';
import 'result_page.dart';

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  double _sleepHours = 7.5;
  double _productivityScore = 5.0;

  void _getPrediction() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ResultPage(
          sleepHours: _sleepHours,
          productivityScore: _productivityScore,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Input Data Harian'),
        backgroundColor: darkPurple,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              // TODO: Arahkan ke Profile Page
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bagaimana tidurmu semalam?',
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 24),
            SleepInputCard(
              sleepHours: _sleepHours,
              onChanged: (value) {
                setState(() {
                  _sleepHours = value;
                });
              },
            ),
            const SizedBox(height: 40),
            Text(
              'Bagaimana produktivitasmu hari ini?',
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 24),
            ProductivityInputCard(
              productivityScore: _productivityScore,
              onChanged: (value) {
                setState(() {
                  _productivityScore = value;
                });
              },
            ),
            const SizedBox(height: 50),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _getPrediction,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  textStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                child: const Text('Lihat Prediksi'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
