import 'package:flutter/material.dart';

class Navbar extends StatelessWidget {
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              'Menu',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Cadastro'),
            onTap: () {
              // Fechar drawer e navegar para página principal usando popAndPushNamed
              Navigator.popAndPushNamed(context, '/');
            },
          ),
          ListTile(
            leading: const Icon(Icons.contacts),
            title: const Text('Contatos'),
            onTap: () {
              Navigator.popAndPushNamed(context, '/contatos');
            },
          ),
        ],
      ),
    );
  }
}
