import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:url_launcher/url_launcher.dart';

/// Equivalente genérico às PdfXxxActivity.java originais (todas seguiam
/// o mesmo padrão: abrir um PDF do assets + botão opcional de download).
class PdfViewerScreen extends StatefulWidget {
  final String title;
  final String assetPath; // ex: 'assets/pdf/PROTOCOLO-HPP-GSA.pdf'
  final String? downloadUrl; // link do Firebase Storage, se houver

  const PdfViewerScreen({
    super.key,
    required this.title,
    required this.assetPath,
    this.downloadUrl,
  });

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  late Future<String> _pdfFilePathFuture;

  @override
  void initState() {
    super.initState();
    _pdfFilePathFuture = _loadFromAsset(widget.assetPath);
  }

  // flutter_pdfview precisa de um arquivo real; copiamos o asset para
  // o diretório temporário do app na primeira abertura.
  Future<String> _loadFromAsset(String assetPath) async {
    final bytes = await rootBundle.load(assetPath);
    final dir = await getTemporaryDirectory();
    final fileName = assetPath.split('/').last;
    final file = File('${dir.path}/$fileName');
    await file.writeAsBytes(bytes.buffer.asUint8List(), flush: true);
    return file.path;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder<String>(
              future: _pdfFilePathFuture,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                return PDFView(filePath: snapshot.data!);
              },
            ),
          ),
          if (widget.downloadUrl != null)
            Padding(
              padding: const EdgeInsets.all(12),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.download),
                  label: const Text('Baixar PDF'),
                  onPressed: () => launchUrl(Uri.parse(widget.downloadUrl!),
                      mode: LaunchMode.externalApplication),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
