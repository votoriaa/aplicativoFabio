import 'package:flutter/material.dart';
import 'welcome_page.dart';
import 'level_selection_page.dart';

/// Arquivo de demonstração das telas do Mundo Verde
/// 
/// Este arquivo serve como exemplo de como usar as duas telas criadas:
/// 1. WelcomePage - Tela de boas-vindas
/// 2. LevelSelectionPage - Tela de seleção de níveis
/// 
/// Para usar essas telas, importe-as no seu app.dart:
/// 
/// ```dart
/// import 'presentation/pages/mundo_verde/welcome_page.dart';
/// 
/// class MyApp extends StatelessWidget {
///   @override
///   Widget build(BuildContext context) {
///     return MaterialApp(
///       home: WelcomePage(),
///     );
///   }
/// }
/// ```

class MundoVerdeDemo extends StatelessWidget {
  const MundoVerdeDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mundo Verde Demo',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: WelcomePage(),
      routes: {
        '/welcome': (context) => WelcomePage(),
        '/levels': (context) => LevelSelectionPage(),
      },
    );
  }
}

/// Classe utilitária para navegação entre as telas
class MundoVerdeNavigation {
  static void goToWelcome(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => WelcomePage()),
      (route) => false,
    );
  }

  static void goToLevelSelection(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LevelSelectionPage()),
    );
  }
}
