import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/score_result_card.dart';
import '../widgets/score_field.dart';
import '../widgets/score_button.dart';

/// MEOWS - Modified Early Obstetric Warning Score (gestante).
/// Lógica de sub-pontuação traduzida 1:1 de MeowsActivity.java.
class MeowsScreen extends StatefulWidget {
  const MeowsScreen({super.key});

  @override
  State<MeowsScreen> createState() => _MeowsScreenState();
}

class _MeowsScreenState extends State<MeowsScreen> {
  final _respiratoriaCtrl = TextEditingController();
  final _cardiacaCtrl = TextEditingController();
  final _temperaturaCtrl = TextEditingController();
  final _sistolicaCtrl = TextEditingController();
  final _diastolicaCtrl = TextEditingController();
  final _urinarioCtrl = TextEditingController();
  final _construcaoCtrl = TextEditingController();

  int? _valorRespiratoria;
  int? _valorCardiaca;
  int? _valorTemperatura;
  int? _valorSistolica;
  int? _valorDiastolica;
  int? _valorUrinario;
  int? _valorConsciencia;

  double? _score;
  String _conduta = '';
  Color _cor = AppColors.neutro;

  int etRespiratoria(int i) {
    if (i >= 9 && i <= 14) return 0;
    if (i >= 15 && i <= 20) return 1;
    if (i >= 21 && i <= 29) return 2;
    if (i >= 30) return 3;
    if (i <= 8) return 2;
    return 0;
  }

  int etCardiaca(int i) {
    if (i >= 51 && i <= 100) return 0;
    if (i >= 101 && i <= 110) return 1;
    if (i >= 111 && i <= 129) return 2;
    if (i >= 41 && i <= 50) return 1;
    if (i >= 130) return 3;
    if (i <= 40) return 2;
    return 0;
  }

  int etTemperatura(double d) {
    if (d >= 35.1 && d <= 37.4) return 0;
    if (d >= 37.5 && d <= 38.9) return 2;
    if (d >= 39.0) return 3;
    if (d <= 35.0) return 2;
    return 0;
  }

  int etSistolica(int i) {
    if (i >= 90 && i <= 139) return 0;
    if (i >= 140 && i <= 149) return 1;
    if (i >= 150 && i <= 159) return 2;
    if (i >= 160) return 3;
    if (i >= 81 && i <= 89) return 1;
    if (i >= 71 && i <= 80) return 2;
    if (i <= 70) return 3;
    return 0;
  }

  int etDiastolica(int i) {
    if (i >= 46 && i <= 89) return 0;
    if (i >= 90 && i <= 99) return 1;
    if (i >= 100 && i <= 109) return 2;
    if (i >= 110) return 3;
    if (i <= 45) return 1;
    return 0;
  }

  int etUrinario(int i) {
    if (i == 0) return 0;
    if (i >= 11 && i <= 30) return 2;
    if (i >= 1 && i <= 10) return 3;
    if (i >= 31) return 0;
    return 0;
  }

  int etConsciencia(int i) => i == 1 ? 3 : 0;

  void _limpar() {
    _respiratoriaCtrl.clear();
    _cardiacaCtrl.clear();
    _temperaturaCtrl.clear();
    _sistolicaCtrl.clear();
    _diastolicaCtrl.clear();
    _urinarioCtrl.clear();
    _construcaoCtrl.clear();
    setState(() {
      _valorRespiratoria = null;
      _valorCardiaca = null;
      _valorTemperatura = null;
      _valorSistolica = null;
      _valorDiastolica = null;
      _valorUrinario = null;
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
        _diastolicaCtrl.text.isEmpty ||
        _urinarioCtrl.text.isEmpty ||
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
        (_valorDiastolica ?? 0) +
        (_valorUrinario ?? 0) +
        (_valorConsciencia ?? 0);

    Color cor;
    String conduta;
    if (total <= 2) {
      cor = AppColors.azul;
      conduta = 'Risco baixo. Manter monitorização de rotina.'; // R.string.meows_azul
    } else if (total == 3) {
      cor = AppColors.verde;
      conduta = 'Risco baixo-moderado. Reavaliar em intervalo curto.'; // R.string.meows_verde
    } else if (total >= 4 && total <= 5) {
      cor = AppColors.laranja;
      conduta = 'Risco moderado. Comunicar equipe médica/obstétrica.'; // R.string.meows_laranja
    } else {
      cor = AppColors.vermelho;
      conduta = 'Risco alto. Avaliação médica urgente.'; // R.string.meows_vermelho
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
              "MEOWS",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Modified Early Obstetric Warning Score",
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
              title: "Pressão Diastólica",
              icon: Icons.favorite_border,
              controller: _diastolicaCtrl,
              score: _valorDiastolica,
              onChanged: (v) {
                setState(() {
                  _valorDiastolica =
                  v.isEmpty ? null : etDiastolica(int.tryParse(v) ?? 0);
                });
              },
            ),
            ScoreField(
              title: "Débito Urinário",
              icon: Icons.water_drop,
              controller: _urinarioCtrl,
              score: _valorUrinario,
              onChanged: (v) {
                setState(() {
                  _valorUrinario =
                  v.isEmpty ? null : etUrinario(int.tryParse(v) ?? 0);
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
