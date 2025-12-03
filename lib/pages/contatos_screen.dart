import 'package:flutter/material.dart';
import '../models/contact.dart';
import '../repository/contacts_repository.dart';
import '../widgets/navbar_drawer.dart';
import '../widgets/navbar_bottom.dart';

class ContatosScreen extends StatefulWidget {
  const ContatosScreen({super.key});

  @override
  State<ContatosScreen> createState() => _ContatosScreen();
}

class _ContatosScreen extends State<ContatosScreen> {
  List<Contact> contatos = [];

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  void _carregar() {
    contatos = ContactsRepository.instance.getAll();
    setState(() {});
  }

  void _excluirContato(Contact c) {
    ContactsRepository.instance.remove(c);
    _carregar();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Contato excluído')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contatos')),
      drawer: const Navbar(),
      body: SafeArea(
        child: contatos.isEmpty
            ? const Center(child: Text('Nenhum contato cadastrado'))
            : ListView.builder(
                itemCount: contatos.length,
                itemBuilder: (context, index) {
                  final c = contatos[index];
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(
                        c.nome.isNotEmpty ? c.nome[0].toUpperCase() : '?',
                      ),
                    ),
                    title: Text('${c.nome} ${c.sobrenome}'),
                    subtitle: Text(c.telefone),
                    onTap: () {
                      // Ao clicar, abrir detalhe em uma nova página modal simples
                      showModalBottomSheet(
                        context: context,
                        builder: (context) => Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Nome: ${c.nome} ${c.sobrenome}',
                                style: const TextStyle(fontSize: 18),
                              ),
                              const SizedBox(height: 8),
                              Text('Telefone: ${c.telefone}'),
                              const SizedBox(height: 12),
                              // Botão excluir no rodapé com ícone de lixeira vermelho
                              Align(
                                alignment: Alignment.centerRight,
                                child: IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () {
                                    Navigator.pop(
                                      context,
                                    ); // fechar modal antes de excluir
                                    _excluirContato(c);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 1),
    );
  }
}
