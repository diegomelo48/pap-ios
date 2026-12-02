# PAP App — projeto Flutter (Android + iOS)

Portado a partir do app Android original (Java) "devdiego.gsa.pap".

## Como rodar
1. Instale o Flutter (https://docs.flutter.dev/get-started/install)
2. `flutter pub get`
3. `flutter run` (escolha o dispositivo Android ou o simulador iOS)

## O que já está pronto
- Navegação inferior (Home / Sobre o PAP / Mais / Sobre o App / Política) — main_screen.dart
- Splash screen — main.dart (SplashScreen)
- **Calculadoras de escore com lógica traduzida linha a linha do Java original:**
  - Score NEWS — lib/screens/news_screen.dart
  - Score MEOWS — lib/screens/meows_screen.dart
  - Score PEWS — lib/screens/pews_screen.dart
- Visualizador de PDF genérico (Protocolos, CPAV, Portfólio) — pdf_viewer_screen.dart
- Tela de Redes Sociais (WhatsApp/Instagram/Facebook/Email/Endereço/Site)
- Telas de texto: Sobre o PAP, Sobre o App, Política de Privacidade (WebView)

## Pendências / o que você precisa completar
1. **Assets**: copie os PDFs reais para `assets/pdf/`:
   - PROTOCOLO-HPP-GSA.pdf, PROTOCOLO-SEPSE-GSA.pdf, PROTOCOLO-SHEG-GSA.pdf,
     cpav.pdf, Portfolio.pdf
   (esses nomes já estão referenciados no código, é só colocar os arquivos)
2. **Imagens**: copie o logo (`pap.png` etc.) para `assets/images/`
3. **politica_privacidade.html**: troque o placeholder em `assets/html/` pelo
   conteúdo real usado no app Android (pasta assets/ do projeto original)
4. **Textos de conduta clínica**: os textos exibidos após calcular cada
   escore (ex: "Risco baixo...") são placeholders genéricos — troque pelos
   textos exatos de `strings.xml` (`R.string.news_azul`, `pews_amarelo`, etc.)
   caso sejam diferentes do que foi assumido aqui
5. **Cores**: `lib/theme/app_colors.dart` tem cores aproximadas para
   azul/verde/amarelo/laranja/vermelho — ajuste para bater exatamente com os
   drawables originais (result_verde, score_vermelho, etc.), se tiver os
   valores hexadecimais exatos
6. **Ícone do app / nome / bundle id**: configurar em `ios/Runner` e
   `android/app` quando gerar os projetos nativos (`flutter create .` dentro
   da pasta, se necessário, para gerar as pastas ios/ e android/)

## Por que a lógica dos escores foi prioridade
NEWS, MEOWS e PEWS são ferramentas de decisão clínica — qualquer erro na
tradução das faixas de pontuação teria impacto direto. Por isso essas três
telas replicam exatamente as condições `if/else` do Java original, incluindo
os mesmos limites numéricos.
