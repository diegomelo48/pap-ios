import 'package:flutter/material.dart';
import 'news_screen.dart';
import 'meows_screen.dart';
import 'pews_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scores"),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            _ScoreButton(
              label: 'Score NEWS',
              image: 'assets/images/ic_news.png',
              color: Colors.teal,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NewsScreen()),
              ),
            ),

            const SizedBox(height: 18),

            _ScoreButton(
              label: 'Score MEOWS',
              image: 'assets/images/ic_meows.png',
              color: Colors.purple,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MeowsScreen()),
              ),
            ),

            const SizedBox(height: 18),

            _ScoreButton(
              label: 'Score PEWS',
              image: 'assets/images/ic_pews.png',
              color: Colors.indigo,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PewsScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScoreButton extends StatelessWidget {
  final String label;
  final String image;
  final Color color;
  final VoidCallback onTap;

  const _ScoreButton({
    super.key,
    required this.label,
    required this.image,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 90,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 6,
          shadowColor: Colors.black26,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Row(
          children: [

            // Ícone
            SizedBox(
              width: 60,
              child: Image.asset(
                image,
                width: 52,
                height: 52,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(width: 18),

            // Texto
            Expanded(
              child: Text(
                label,
                textAlign: TextAlign.left,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: .5,
                ),
              ),
            ),

            // Seta
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.white70,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}