import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/score_result_card.dart';
import '../widgets/score_field.dart';
import '../widgets/score_button.dart';

/// NEWS - National Early Warning Score (paciente adulto clínico/cirúrgico).
/// Lógica de sub-pontuação traduzida 1:1 de NewsActivity.java.
class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  final _respiratoriaCtrl = TextEditingController();
  final _cardiacaCtrl = TextEditingController();
  final _temperaturaCtrl = TextEditingController();
  final _sistolicaCtrl = TextEditingController();
  final _oxigenioCtrl = TextEditingController(); // SpO2 %
  final _o2Ctrl = TextEditingController(); // uso de O2 suplementar (0/1)
  final _construcaoCtrl = TextEditingController(); // nível de consciência (0/1)

  int? _valorRespiratoria;
  int? _valorCardiaca;
  int? _valorTemperatura;
  int? _valorSistolica;
  int? _valorOxigenio;
  int? _valorO2;
  int? _valorConsciencia;

  double? _score;
  String _conduta = '';
  Color _cor = AppColors.neutro;

  // ---- Sub-pontuações (equivalentes aos métodos etXxx do Android) ----

  int etRespiratoria(int i) {
    if (i >= 12 && i <= 20) return 0;
    if (i >= 9 && i <= 11) return 1;
    if (i >= 21 && i <= 24) return 2;
    if (i >= 25) return 3;
    if (i <= 8) return 3;
    return 0;
  }

  int etCardiaca(int i) {
    if (i >= 51 && i <= 90) return 0;
    if (i >= 41 && i <= 50) return 1;
    if (i >= 91 && i <= 100) return 1;
    if (i >= 111 && i <= 130) return 2;
    if (i >= 131) return 3;
    if (i <= 40) return 3;
    return 0;
  }

  int etTemperatura(double d) {
    if (d >= 36.1 && d <= 38.0) return 0;
    if (d >= 38.1 && d <= 39.1) return 1;
    if (d >= 39.1) return 2;
    if (d >= 35.1 && d <= 36.0) return 2;
    if (d <= 35.0) return 3;
    return 0;
  }

  int etSistolica(int i) {
    if (i >= 111 && i <= 219) return 0;
    if (i >= 101 && i <= 110) return 1;
    if (i >= 91 && i <= 100) return 2;
    if (i <= 90) return 3;
    return 0;
  }

  int etOxigenio(int i) {
    if (i >= 96) return 0;
    if (i >= 94 && i <= 95) return 1;
    if (i >= 92 && i <= 93) return 2;
    if (i <= 91) return 3;
    return 0;
  }

  int etO2(int i) => i == 1 ? 2 : 0;

  int etConsciencia(int i) => i == 1 ? 3 : 0;

  void _limpar() {
    _respiratoriaCtrl.clear();
    _cardiacaCtrl.clear();
    _temperaturaCtrl.clear();
    _sistolicaCtrl.clear();
    _oxigenioCtrl.clear();
    _o2Ctrl.clear();
    _construcaoCtrl.clear();
    setState(() {
      _valorRespiratoria = null;
      _valorCardiaca = null;
      _valorTemperatura = null;
      _valorSistolica = null;
      _valorOxigenio = null;
      _valorO2 = null;
      _valorConsciencia = null;
      _score = null;
      _conduta = '';
      _cor = AppColors.neutro;
    });
  }

  void _calcular() {
    if (_respiratoriaCtrl.text.isEmpty ||
        _cardiacaCtrl.text.isEmpty ||
        _temperaturaCtrl.text.isEmpty ||
        _sistolicaCtrl.text.isEmpty ||
        _oxigenioCtrl.text.isEmpty ||
        _o2Ctrl.text.isEmpty ||
        _construcaoCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preencha todos os campos obrigatórios.')),
      );
      return;
    }

    final total = (_valorRespiratoria ?? 0) +
        (_valorCardiaca ?? 0) +
        (_valorTemperatura ?? 0) +
        (_valorSistolica ?? 0) +
        (_valorO2 ?? 0) +
        (_valorOxigenio ?? 0) +
        (_valorConsciencia ?? 0);

    Color cor;
    String conduta;
    if (total == 0) {
      cor = AppColors.azul;
      conduta = 'Risco baixo. Manter monitorização de rotina.'; // ajuste conforme R.string.news_azul
    } else if (total >= 1 && total <= 4) {
      cor = AppColors.verde;
      conduta = 'Risco baixo. Reavaliar sinais vitais periodicamente.'; // R.string.news_verde
    } else if (total >= 5 && total <= 6) {
      cor = AppColors.laranja;
      conduta = 'Risco médio. Comunicar a equipe médica e intensificar monitorização.'; // R.string.news_laranja
    } else {
      cor = AppColors.vermelho;
      conduta = 'Risco alto. Avaliação médica urgente / acionar time de resposta rápida.'; // R.string.news_vermelho
    }

    setState(() {
      _score = total.toDouble();
      _cor = cor;
      _conduta = conduta;
    });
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
              "NEWS",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "National Early Warning Score",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ScoreField(
              title: "Frequência Respiratória",
              icon: Icons.air,
              controller: _respiratoriaCtrl,
              score: _valorRespiratoria,
              onChanged: (v) {
                setState(() {
                  _valorRespiratoria =
                  v.isEmpty ? null : etRespiratoria(int.tryParse(v) ?? 0);
                });
              },
            ),
            ScoreField(
              title: "Frequência Cardíaca",
              icon: Icons.favorite,
              controller: _cardiacaCtrl,
              score: _valorCardiaca,
              onChanged: (v) {
                setState(() {
                  _valorCardiaca =
                  v.isEmpty ? null : etCardiaca(int.tryParse(v) ?? 0);
                });
              },
            ),
            ScoreField(
              title: "Temperatura",
              icon: Icons.thermostat,
              controller: _temperaturaCtrl,
              score: _valorTemperatura,
              decimal: true,
              onChanged: (v) {
                setState(() {
                  _valorTemperatura =
                  v.isEmpty ? null : etTemperatura(double.tryParse(v) ?? 0);
                });
              },
            ),
            ScoreField(
              title: "Pressão Sistólica",
              icon: Icons.monitor_heart,
              controller: _sistolicaCtrl,
              score: _valorSistolica,
              onChanged: (v) {
                setState(() {
                  _valorSistolica =
                  v.isEmpty ? null : etSistolica(int.tryParse(v) ?? 0);
                });
              },
            ),
            ScoreField(
              title: "Saturação de O₂",
              icon: Icons.air,
              controller: _oxigenioCtrl,
              score: _valorOxigenio,
              onChanged: (v) {
                setState(() {
                  _valorOxigenio =
                  v.isEmpty ? null : etOxigenio(int.tryParse(v) ?? 0);
                });
              },
            ),
            ScoreField(
              title: "Oxigênio Suplementar (0=Não / 1=Sim)",
              icon: Icons.medical_services,
              controller: _o2Ctrl,
              score: _valorO2,
              onChanged: (v) {
                setState(() {
                  _valorO2 =
                  v.isEmpty ? null : etO2(int.tryParse(v) ?? 0);
                });
              },
            ),
            ScoreField(
              title: "Nível de Consciência",
              icon: Icons.psychology,
              controller: _construcaoCtrl,
              score: _valorConsciencia,
              onChanged: (v) {
                setState(() {
                  _valorConsciencia =
                  v.isEmpty ? null : etConsciencia(int.tryParse(v) ?? 0);
                });
              },
            ),
            const SizedBox(height: 8),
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
