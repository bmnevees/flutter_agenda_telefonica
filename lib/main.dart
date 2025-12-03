import 'package:flutter/material.dart';
import 'pages/principal_screen.dart';
import 'pages/contatos_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cadastro Agenda',
      theme: ThemeData(useMaterial3: true, primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => const PrincipalScreen(),
        '/contatos': (context) => const ContatosScreen(),
      },
    );
  }
}
