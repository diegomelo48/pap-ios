import 'package:flutter/material.dart';

class ScoreField extends StatelessWidget {
  final String title;
  final IconData icon;
  final TextEditingController controller;
  final int? score;
  final bool decimal;
  final ValueChanged<String> onChanged;

  const ScoreField({
    super.key,
    required this.title,
    required this.icon,
    required this.controller,
    required this.score,
    required this.onChanged,
    this.decimal = false,
  });

  Color _scoreColor() {
    if (score == null) {
      return Colors.grey.shade400;
    }

    switch (score) {
      case 0:
        return Colors.green;
      case 1:
        return Colors.amber;
      case 2:
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shadowColor: Colors.black12,
      margin: const EdgeInsets.only(bottom: 18),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// Cabeçalho
            Row(
              children: [

                CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.teal.shade50,
                  child: Icon(
                    icon,
                    color: Colors.teal,
                    size: 24,
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            Row(
              children: [

                Expanded(
                  child: TextField(
                    controller: controller,
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: decimal,
                    ),
                    onChanged: onChanged,
                    style: const TextStyle(fontSize: 18),
                    decoration: InputDecoration(
                      hintText: "Digite o valor",

                      prefixIcon: const Icon(Icons.edit),

                      filled: true,
                      fillColor: Colors.grey.shade100,

                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 18,
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),

                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: Colors.grey.shade300,
                        ),
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(
                          color: Colors.teal,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 18),

                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: _scoreColor(),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    score?.toString() ?? "-",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}