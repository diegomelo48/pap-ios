import 'package:flutter/material.dart';

class ScoreResultCard extends StatelessWidget {
  final double? score;
  final String conduta;
  final Color color;

  const ScoreResultCard({
    super.key,
    required this.score,
    required this.conduta,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {

    if (score == null) {
      return const SizedBox();
    }

    return Card(
      elevation: 6,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [

            const Text(
              "SCORE",
              style: TextStyle(
                fontSize: 18,
                letterSpacing: 2,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 15),

            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                score!.toStringAsFixed(0),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              _tituloRisco(),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: color,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              conduta,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _tituloRisco() {

    if (color == Colors.blue) {
      return "🟦 RISCO BAIXO";
    }

    if (color == Colors.green) {
      return "🟢 RISCO BAIXO";
    }

    if (color == Colors.orange) {
      return "🟠 RISCO MODERADO";
    }

    return "🔴 RISCO ALTO";
  }
}