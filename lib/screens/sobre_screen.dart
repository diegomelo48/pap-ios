import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class SobreScreen extends StatelessWidget {
  const SobreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sobre o Aplicativo')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Pontuação de Alerta Precoce', // troque pelo texto real de @string/titulo_inicio
                  style: TextStyle(
                      fontSize: 20, color: AppColors.primary, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Image.asset('assets/images/pap.png', width: 140, height: 140,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.local_hospital, size: 140, color: AppColors.primary)),
                const SizedBox(height: 8),
                const Text('©Copyright - 2020',
                    style: TextStyle(
                        fontStyle: FontStyle.italic, color: AppColors.primary, fontSize: 16)),
                const Text(
                  'Todos os direitos reservados', // @string/reservados
                  style: TextStyle(
                      fontStyle: FontStyle.italic, color: AppColors.primary, fontSize: 16),
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(top: 16, bottom: 4),
                    child: Text('Objetivos do Aplicativo:',
                        style: TextStyle(
                            color: AppColors.primary, fontSize: 17, fontWeight: FontWeight.w600)),
                  ),
                ),
                const Text(
                  '1. Identificação Rápida da Deterioração Clínica:\n'
                  'Auxiliar profissionais de saúde na identificação precoce de sinais de '
                  'agravamento clínico de pacientes através da análise automatizada dos sinais vitais.\n\n'
                  '2. Cálculo Automatizado dos Escores de Alerta:\n'
                  'Executar o cálculo imediato dos seguintes escores:\n'
                  '• MEOWS (Modified Early Obstetric Warning Score) – voltado para gestantes.\n'
                  '• NEWS (National Early Warning Score) – para adultos clínicos.\n'
                  '• PEWS (Pediatric Early Warning Score) – para pacientes pediátricos.\n\n'
                  '3. Emissão de Alertas e Sugestões de Condutas:\n'
                  'Gerar alertas visuais e sonoros com orientações de condutas clínicas com base '
                  'na gravidade do escore calculado, indicando se o caso é estável, requer atenção ou é crítico.\n\n'
                  '4. Padronização e Segurança Assistencial:\n'
                  'Promover a padronização da avaliação de risco clínico entre os profissionais de '
                  'saúde, contribuindo para uma resposta mais rápida e segura em situações críticas.\n\n'
                  '5. Facilidade de Uso e Mobilidade:\n'
                  'Disponibilizar uma ferramenta móvel, prática e intuitiva, que funcione em '
                  'dispositivos Android e iOS e possa ser utilizada em qualquer ambiente hospitalar, '
                  'ambulatorial ou domiciliar.',
                  style: TextStyle(color: Colors.black87),
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(top: 16, bottom: 4),
                    child: Text('Público-Alvo:',
                        style: TextStyle(
                            color: AppColors.primary, fontSize: 17, fontWeight: FontWeight.w600)),
                  ),
                ),
                const Text(
                  '1. Profissionais de Enfermagem:\n'
                  'Técnicos e enfermeiros que realizam monitoramento constante de sinais vitais e '
                  'tomam decisões iniciais quanto à necessidade de intervenção ou comunicação com a equipe médica.\n\n'
                  '2. Médicos:\n'
                  'Especialmente os que atuam em pronto atendimentos, unidades de terapia intensiva, '
                  'obstetrícia e pediatria, facilitando a tomada de decisão rápida.\n\n'
                  '3. Fisioterapeutas e Outros Profissionais da Saúde:\n'
                  'Que atuam diretamente com pacientes internados ou em acompanhamento clínico e '
                  'necessitam identificar precocemente alterações no estado geral do paciente.\n\n'
                  '4. Estudantes da Área da Saúde:\n'
                  'Como ferramenta de aprendizado e simulação de escores de alerta precoce baseados '
                  'em casos clínicos e dados fictícios.',
                  style: TextStyle(color: Colors.black87),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
