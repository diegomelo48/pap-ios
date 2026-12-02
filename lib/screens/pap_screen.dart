import 'package:flutter/material.dart';

class PapScreen extends StatelessWidget {
  const PapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sobre a PAP')),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Text(
          'As equipes de respostas rápidas foram desenvolvidas pela primeira vez no Liverpool '
          'Hospital em Sydney, na Austrália nos anos 90. E pretendiam permitir um acesso célere de '
          'equipes especializadas no tratamento de doentes críticos, denominadas equipes de '
          'emergência médica hospitalar, aos locais onde se detectava uma deterioração grave do '
          'estado clínico dos doentes. (Lee Et Al. 1995, P.183)\n'
          'Estas equipes foram o ponto de partida para o desenvolvimento dos sistemas de alerta '
          'precoce, com o intuito de acionar equipes respostas rápidas para travar a degradação do '
          'estado clínico dos doentes.\n\n'
          'O primeiro sistema desenvolvido baseava-se em conhecimento empírico dos autores. '
          'Denominado de: EWS (Early Warning Score), traduzindo PAP (Pontuação de Alerta Precoce), '
          'elaborado em 1997. Foi desenvolvido como uma escala de pontuações para servir como '
          'alerta, facilitando o apoio clínico competente junto ao doente que demonstrasse sinais '
          'fisiológicos compatíveis com uma possível situação crítica. (Morgan e Wright, 2007, '
          'P. 747-748)\n'
          'Garantindo a identificação precoce do risco de deterioração clínica do paciente, facilita '
          'padronizar o atendimento de urgências mesmo na ausência da equipe médica assistente '
          'neste momento.\n\n'
          'Visando reduzir a incidência de: mortalidades intra-hospitalares; diversas morbidades e '
          'riscos de sequelas aos pacientes. Favorecendo a segurança do paciente, da equipe '
          'multiprofissional e da instituição. Existem estudos com vários modelos de EWS (PAP), com '
          'diferentes fórmulas de cálculo (aproximadamente 33 no mundo), para tal usamos os '
          'seguintes abaixo:\n'
          '• Maternidade: MEOWS – Modified Early Obstetric Warning System (Sistema de Alerta '
          'Obstétrico Precoce Modificado).\n'
          '• Adulto Clínico/Cirúrgico: NEWS – National Early Warning Score (Pontuação Nacional de '
          'Alerta Precoce).\n'
          '• Pediátrico/Infantil: PEWS – Pediatric Early Warning Score (Pontuação Pediátrica de '
          'Alerta Precoce).\n\n'
          'Diante da importância dessa ferramenta, que vem sendo utilizada em diversos países de '
          'forma eficiente salvando vidas, a Gestão e Saúde da Amazônia – GSA, desenvolveu através '
          'de tecnologias um App para celulares denominado: PAP App, otimizando a interpretação dos '
          'escores de alerta, reduzindo o tempo de tomada de decisões da equipe e melhorando os '
          'indicadores institucionais.\n\n'
          'Quem Pode Utilizar o App?\n'
          'Aplicativo PAP foi criado para ser usado por profissionais da saúde (Médicos, '
          'Enfermeiros, Técnicos de Enfermagem e outros), com a finalidade de tornar mais fácil e '
          'ágil o cálculo da pontuação de alerta precoce, conduzindo de forma mais breve a '
          'assistência a pacientes adultos, obstétricos e pediátricos aos quais se evidencie risco '
          'de deterioração clínica. Após baixado, o App pode ser utilizado até em localidades sem '
          'internet disponível, pois opera em modo Offline.',
        ),
      ),
    );
  }
}
