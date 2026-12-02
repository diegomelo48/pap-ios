import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/score_result_card.dart';
import '../widgets/score_button.dart';

/// PEWS - Pediatric Early Warning Score (paciente pediátrico).
/// Cada categoria é escolhida por opção (0 a 3 pontos), igual ao
/// RadioGroup do PewsActivity.java original.
class PewsScreen extends StatefulWidget {
  const PewsScreen({super.key});

  @override
  State<PewsScreen> createState() => _PewsScreenState();
}

class _PewsCategory {
  final String titulo;
  final List<String> opcoes; // índice = pontuação (0..3)
  int? selecionado;

  _PewsCategory(this.titulo, this.opcoes);
}

class _PewsScreenState extends State<PewsScreen> {
  final _comportamento = _PewsCategory('Comportamento', [
    'Brincar ou dormir confortavelmente',
    'Irritável Consolável',
    'Irritável e Não Consolável',
    'Letárgico, confuso ou resposta a dor reduzida',
  ]);

  final _cardiovascular = _PewsCategory('Cardiovascular', [
    'Corado ou enchimento capilar <1-2 seg',
    'Palidez cutânea ou enchimento capilar 3 seg',
    'Cianose ou enchimento capilar 4 seg. A FC 20 acima ou abaixo da taxa normal',
    'Cianose ou enchimento capilar >4 seg. A FC 30 acima ou abaixo da taxa normal',
  ]);

  final _respiratorio = _PewsCategory('Respiratório', [
    'Dentro da faixa normal, sem retrações e SPO2 98-100% em ar ambiente',
    'FR>10 acima dos limites normais, SPO2 98-100% com qualquer suporte de O2. '
        'SPO2 94-97% em ar ambiente ou usando musculatura acessória',
    'FR>20 acima dos limites normais ou SPO2 90-93% ou retrações',
    'FR 5 abaixo do normal ou SPO2 <90% OU retrações e grunhido',
  ]);

  final _eliminacoes = _PewsCategory('Eliminações', [
    'Produção de urina alvo de 0,5-1 ml/k/h e 0-1 evacuações sem êmese nas últimas 12h',
    '2 evacuações / êmese nas últimas 12h',
    '3 evacuações / êmese nas últimas 12h',
    '< 0,5 ml/k/h de diurese ou 3 evacuações / êmese nas últimas 12h',
  ]);

  double? _score;
  String _conduta = '';
  Color _cor = AppColors.neutro;

  void _limpar() {
    setState(() {
      _comportamento.selecionado = null;
      _cardiovascular.selecionado = null;
      _respiratorio.selecionado = null;
      _eliminacoes.selecionado = null;
      _score = null;
      _conduta = '';
      _cor = AppColors.neutro;
    });
  }

  void _calcular() {
    if (_comportamento.selecionado == null ||
        _cardiovascular.selecionado == null ||
        _respiratorio.selecionado == null ||
        _eliminacoes.selecionado == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecione uma opção em cada categoria.')),
      );
      return;
    }

    final total = _comportamento.selecionado! +
        _cardiovascular.selecionado! +
        _respiratorio.selecionado! +
        _eliminacoes.selecionado!;

    Color cor;
    String conduta;
    if (total >= 0 && total <= 3) {
      cor = AppColors.verde;
      conduta = 'Risco baixo. Manter monitorização de rotina.'; // R.string.pews_verde
    } else if (total >= 4 && total <= 6) {
      cor = AppColors.amarelo;
      conduta = 'Risco moderado. Reavaliar com maior frequência.'; // R.string.pews_amarelo
    } else if (total >= 7 && total <= 9) {
      cor = AppColors.laranja;
      conduta = 'Risco alto. Comunicar equipe médica/pediátrica.'; // R.string.pews_laranja
    } else {
      cor = AppColors.vermelho;
      conduta = 'Risco crítico. Avaliação médica imediata.'; // R.string.pews_vermelho
    }

    setState(() {
      _score = total.toDouble();
      _cor = cor;
      _conduta = conduta;
    });
  }

  Widget _buildCategoria(_PewsCategory categoria, IconData icon) {

    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 18),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [

                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColors.primary,
                  child: Icon(
                    icon,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Text(
                    categoria.titulo,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    categoria.selecionado?.toString() ?? "-",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),

              ],
            ),

            const SizedBox(height: 10),

            ...List.generate(categoria.opcoes.length, (i) {

              return RadioListTile<int>(
                value: i,
                groupValue: categoria.selecionado,
                activeColor: AppColors.primary,
                onChanged: (v) {
                  setState(() {
                    categoria.selecionado = v;
                  });
                },
                title: Text(
                  categoria.opcoes[i],
                  style: const TextStyle(fontSize: 14),
                ),
              );

            }),

          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        centerTitle: false,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "PEWS",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Pediatric Early Warning Score",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildCategoria(
              _comportamento,
              Icons.psychology,
            ),

            _buildCategoria(
              _cardiovascular,
              Icons.favorite,
            ),

            _buildCategoria(
              _respiratorio,
              Icons.air,
            ),

            _buildCategoria(
              _eliminacoes,
              Icons.water_drop,
            ),
            Row(
              children: [

                Expanded(
                  child: ScoreButton(
                    text: "Limpar",
                    icon: Icons.delete_outline,
                    color: Colors.red,
                    onPressed: _limpar,
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: ScoreButton(
                    text: "Calcular",
                    icon: Icons.calculate,
                    color: Colors.green,
                    onPressed: _calcular,
                  ),
                ),

              ],
            ),
            const SizedBox(height: 20),
            ScoreResultCard(score: _score, conduta: _conduta, color: _cor),
          ],
        ),
      ),
    );
  }
}
