import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'pap_screen.dart';
import 'mais_screen.dart';
import 'sobre_screen.dart';
import 'politica_screen.dart';

/// Equivalente ao MainActivity + BottomNavigationView do Android original.
/// Usamos IndexedStack para preservar o estado de cada aba, assim como o
/// FragmentManager original mantinha os fragments.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;

  static const _screens = [
    HomeScreen(),
    PapScreen(),
    MaisScreen(),
    SobreScreen(),
    PoliticaScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.info_outline), label: 'PAP'),
          BottomNavigationBarItem(icon: Icon(Icons.apps), label: 'Mais'),
          BottomNavigationBarItem(icon: Icon(Icons.help_outline), label: 'Sobre'),
          BottomNavigationBarItem(icon: Icon(Icons.privacy_tip_outlined), label: 'Política'),
        ],
      ),
    );
  }
}
