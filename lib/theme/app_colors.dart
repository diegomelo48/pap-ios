import 'package:flutter/material.dart';

/// Cores usadas para sinalizar o nível de risco calculado pelos escores.
/// AJUSTE estes valores para bater exatamente com os drawables
/// result_azul / result_verde / result_amarelo / result_laranja / result_vermelho
/// do projeto Android original (não tínhamos acesso a colors.xml).
class AppColors {
  static const azul = Color(0xFF2196F3);
  static const verde = Color(0xFF4CAF50);
  static const amarelo = Color(0xFFFFEB3B);
  static const laranja = Color(0xFFFF9800);
  static const vermelho = Color(0xFFF44336);
  static const neutro = Color(0xFFE0E0E0); // estado "sem cálculo ainda"

  static const primary = Color(0xFF2C8C4F); // verde institucional (visto no XML "Sobre")
}
