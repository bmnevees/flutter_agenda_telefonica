import 'package:flutter/material.dart';

class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  const AppBottomNav({super.key, required this.currentIndex});

  void _onTap(BuildContext context, int index) {
    if (index == 0) Navigator.popAndPushNamed(context, '/');
    if (index == 1) Navigator.popAndPushNamed(context, '/contatos');
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (i) => _onTap(context, i),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Cadastro'),
        BottomNavigationBarItem(icon: Icon(Icons.contacts), label: 'Contatos'),
      ],
    );
  }
}
