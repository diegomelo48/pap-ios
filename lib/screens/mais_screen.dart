import 'package:flutter/material.dart';
import 'protocolos_screen.dart';
import 'pdf_viewer_screen.dart';
import 'redes_sociais_screen.dart';

class MaisScreen extends StatelessWidget {
  const MaisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Informações')),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.count(
          crossAxisCount: 2,
          childAspectRatio: 0.95,
          children: [
            _MaisCard(
              icon: Icons.picture_as_pdf,
              label: 'Protocolos',
              onTap: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const ProtocolosScreen())),
            ),
            _MaisCard(
              icon: Icons.account_tree,
              label: 'CPAV',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PdfViewerScreen(
                    title: 'CPAV',
                    assetPath: 'assets/pdf/cpav.pdf',
                  ),
                ),
              ),
            ),
            _MaisCard(
              icon: Icons.folder_special,
              label: 'Nosso Portfólio',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PdfViewerScreen(
                    title: 'Nosso Portfólio',
                    assetPath: 'assets/pdf/Portfolio.pdf',
                    downloadUrl:
                        'https://firebasestorage.googleapis.com/v0/b/pontuacao-de-alerta-precoce.appspot.com/o/Portf%C3%B3lio%2FPortfolio.pdf?alt=media&token=a1429d7c-a761-4502-aab5-c4cb57072817',
                  ),
                ),
              ),
            ),
            _MaisCard(
              icon: Icons.share,
              label: 'Nossas\nRedes Sociais',
              onTap: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const RedesSociaisScreen())),
            ),
          ],
        ),
      ),
    );
  }
}

class _MaisCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _MaisCard({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 56, color: Colors.blueGrey),
            const Divider(indent: 20, endIndent: 20),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2F4F4F)),
            ),
          ],
        ),
      ),
    );
  }
}
