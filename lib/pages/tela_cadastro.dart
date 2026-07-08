import 'package:flutter/material.dart';
import 'tela_home.dart';

class TelaCadastro extends StatefulWidget {
  @override
  State<TelaCadastro> createState() => _TelaCadastroState();
}

class _TelaCadastroState extends State<TelaCadastro> {
  final nomeController = TextEditingController();
  final emailController = TextEditingController();
  final senhaController = TextEditingController();
  final confirmarController = TextEditingController();

  String mensagem = '';

  void cadastrar() {
    setState(() {
      if (nomeController.text.isEmpty) {
        mensagem = 'nome';
      } else if (emailController.text.isEmpty) {
        mensagem = 'email';
      } else if (!emailController.text.contains('@')) {
        mensagem = 'Digite um email válido';
      } else if (senhaController.text.isEmpty) {
        mensagem = 'senha';
      } else if (senhaController.text.length < 6) {
        mensagem = 'Senha com mínimo 6 caracteres';
      } else if (senhaController.text != confirmarController.text) {
        mensagem = 'As senhas não são iguais';
      } else {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const TelaHome(),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastro'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.person_add, size: 100),

            TextField(
              controller: nomeController,
              decoration: const InputDecoration(
                labelText: 'Nome',
              ),
            ),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
              ),
            ),

            TextField(
              controller: senhaController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Senha',
              ),
            ),

            TextField(
              controller: confirmarController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Confirmar Senha',
              ),
            ),

            const SizedBox(height: 10),

            Text(mensagem),

            ElevatedButton(
              onPressed: cadastrar,
              child: const Text('Cadastrar'),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Voltar para Login'),
            ),
          ],
        ),
      ),
    );
  }
}