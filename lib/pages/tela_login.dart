import 'package:flutter/material.dart';
import 'tela_cadastro.dart';
import 'tela_home.dart';

class TelaLogin extends StatefulWidget {
  @override
  State<TelaLogin> createState() => _TelaLoginState();
}

class _TelaLoginState extends State<TelaLogin> {
  final emailController = TextEditingController();
  final senhaController = TextEditingController();

  String mensagem = '';

  void entrar() {
    setState(() {
      if (emailController.text.isEmpty) {
        mensagem = 'Digite seu email';
      } else if (!emailController.text.contains('@')) {
        mensagem = 'Digite um email válido';
      } else if (senhaController.text.isEmpty) {
        mensagem = 'Digite sua senha';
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
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock, size: 100),
              const Text(
                'Login',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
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

              const SizedBox(height: 10),

              Text(
                mensagem,
                style: const TextStyle(color: Colors.red),
              ),

              ElevatedButton(
                onPressed: entrar,
                child: const Text('Entrar'),
              ),

              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TelaCadastro(),
                    ),
                  );
                },
                child: const Text('Criar conta'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}