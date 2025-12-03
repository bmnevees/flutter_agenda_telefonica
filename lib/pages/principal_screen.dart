import 'package:flutter/material.dart';
import '../widgets/navbar_drawer.dart';
import '../widgets/navbar_bottom.dart';
import '../repository/contacts_repository.dart';
import '../models/contact.dart';

class PrincipalScreen extends StatefulWidget {
  const PrincipalScreen({super.key});

  @override
  State<PrincipalScreen> createState() => _PrincipalScreenState();
}

class _PrincipalScreenState extends State<PrincipalScreen> {
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController sobrenomeController = TextEditingController();
  final TextEditingController telefoneController = TextEditingController();

  void salvarContato() {
    final String nome = nomeController.text.trim();
    final String sobrenome = sobrenomeController.text.trim();
    final String telefone = telefoneController.text.trim();

    if (nome.isEmpty || sobrenome.isEmpty || telefone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Preencha todos os campos!")),
      );
      return;
    }

    ContactsRepository.instance.add(
      Contact(nome: nome, sobrenome: sobrenome, telefone: telefone),
    );

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Contato cadastrado!")));

    nomeController.clear();
    sobrenomeController.clear();
    telefoneController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      drawer: Navbar(),
      bottomNavigationBar: const AppBottomNav(currentIndex: 0),

      appBar: AppBar(
        title: const Center(
          child: Text("Cadastro Agenda", style: TextStyle(fontSize: 28)),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Stack(
        children: [
          // ÍCONE DE FUNDO
          Positioned(
            top: 120,
            left: 50,
            child: Icon(
              Icons.contact_phone,
              size: 250,
              color: Colors.grey.shade300,
            ),
          ),

          // CAMPOS DE CADASTRO
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 120),

                TextField(
                  controller: nomeController,
                  decoration: const InputDecoration(
                    labelText: "Nome",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: sobrenomeController,
                  decoration: const InputDecoration(
                    labelText: "Sobrenome",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: telefoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: "Telefone com DDD",
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: salvarContato,
        icon: const Icon(Icons.save),
        label: const Text("Cadastrar Contato"),
        backgroundColor: Colors.blue,
      ),
    );
  }
}
