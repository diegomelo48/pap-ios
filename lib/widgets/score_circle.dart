import 'package:flutter/material.dart';

class ScoreCircle extends StatelessWidget {
  final int? score;

  const ScoreCircle({
    super.key,
    required this.score,
  });

  Color _color() {
    if (score == null) return Colors.grey.shade300;

    switch (score) {
      case 0:
        return Colors.green;
      case 1:
        return Colors.yellow.shade700;
      case 2:
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: _color(),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        score?.toString() ?? "-",
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
    );
  }
}