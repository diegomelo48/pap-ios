import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class RedesSociaisScreen extends StatelessWidget {
  const RedesSociaisScreen({super.key});

  Future<void> _abrir(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  Future<void> _abrirWhatsapp() async {
    final texto = Uri.encodeComponent(
        'Olá, vim através do Aplicativo e tenho a seguinte pergunta:');
    await _abrir('https://api.whatsapp.com/send?phone=5591980368626&text=$texto');
  }

  Future<void> _abrirEmail() async {
    final uri = Uri(
      scheme: 'mailto',
      path: 'gestaoamazonia@gmail.com',
      query: 'subject=Subject&body=Body',
    );
    await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Redes Sociais')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _botao(context, 'Whatsapp', Icons.chat, Colors.green, _abrirWhatsapp),
            _botao(context, 'Instagram', Icons.camera_alt, Colors.pink,
                () => _abrir('https://www.instagram.com/gestaoamazonia/')),
            _botao(context, 'Facebook', Icons.facebook, Colors.indigo,
                () => _abrir('https://www.facebook.com/GESTAOCSA')),
            _botao(context, 'Email', Icons.email, Colors.red, _abrirEmail),
            _botao(
                context,
                'Endereço',
                Icons.location_on,
                Colors.orange,
                () => _abrir(
                    'https://www.google.com.br/maps/place/Tv.+Francisco+Caldeira+Castelo+Branco,+427+-+F%C3%A1tima,+Bel%C3%A9m+-+PA,+66060-220')),
            _botao(context, 'Nosso Site', Icons.language, Colors.blue,
                () => _abrir('https://www.coopsaudeamazonia.com.br/')),
          ],
        ),
      ),
    );
  }

  Widget _botao(BuildContext context, String label, IconData icon, Color color,
      Future<void> Function() onTap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SizedBox(
        width: double.infinity,
        height: 60,
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            foregroundColor: color,
            backgroundColor: Colors.white,
            side: BorderSide(color: color.withOpacity(0.4)),
          ),
          icon: Icon(icon),
          label: Align(alignment: Alignment.centerLeft, child: Text(label)),
          onPressed: onTap,
        ),
      ),
    );
  }
}
