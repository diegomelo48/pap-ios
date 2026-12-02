import 'package:flutter/material.dart';
import 'pdf_viewer_screen.dart';

class ProtocolosScreen extends StatelessWidget {
  const ProtocolosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Protocolos')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _protocoloBtn(
              context,
              label: 'Protocolo de Sepse',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PdfViewerScreen(
                    title: 'Protocolo de Sepse',
                    assetPath: 'assets/pdf/PROTOCOLO-SEPSE-GSA.pdf',
                    downloadUrl:
                        'https://firebasestorage.googleapis.com/v0/b/pontuacao-de-alerta-precoce.appspot.com/o/Protocolos%2FPROTOCOLO-SEPSE-GSA.pdf?alt=media&token=f82e91d2-cf54-4758-927a-f7c57a0ed301',
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            _protocoloBtn(
              context,
              label: 'Protocolo de HPP',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PdfViewerScreen(
                    title: 'Protocolo de HPP',
                    assetPath: 'assets/pdf/PROTOCOLO-HPP-GSA.pdf',
                    downloadUrl:
                        'https://firebasestorage.googleapis.com/v0/b/pontuacao-de-alerta-precoce.appspot.com/o/Protocolos%2FPROTOCOLO-HPP-GSA.pdf?alt=media&token=38d3f6b9-8570-4cd2-b8ed-e6c11adb13e4',
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            _protocoloBtn(
              context,
              label: 'Protocolo de SHEG',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PdfViewerScreen(
                    title: 'Protocolo de SHEG',
                    assetPath: 'assets/pdf/PROTOCOLO-SHEG-GSA.pdf',
                    downloadUrl:
                        'https://firebasestorage.googleapis.com/v0/b/pontuacao-de-alerta-precoce.appspot.com/o/Protocolos%2FPROTOCOLO-SHEG-GSA.pdf?alt=media&token=86448298-2f62-452c-ad85-2ec88e4f0e27',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _protocoloBtn(BuildContext context,
      {required String label, required VoidCallback onTap}) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton.icon(
        icon: const Icon(Icons.picture_as_pdf),
        label: Text(label),
        onPressed: onTap,
      ),
    );
  }
}
