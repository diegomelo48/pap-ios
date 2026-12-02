import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// Equivalente ao PoliticaFragment.java, que carregava
/// file:///android_asset/politica_privacidade.html num WebView.
/// Aqui carregamos o mesmo HTML via WebView, mas empacotado como asset Flutter.
class PoliticaScreen extends StatefulWidget {
  const PoliticaScreen({super.key});

  @override
  State<PoliticaScreen> createState() => _PoliticaScreenState();
}

class _PoliticaScreenState extends State<PoliticaScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.disabled)
      ..loadFlutterAsset('assets/html/politica-pap.html');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Política de Privacidade')),
      backgroundColor: const Color(0xFFC3C3C3),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: WebViewWidget(controller: _controller),
      ),
    );
  }
}
