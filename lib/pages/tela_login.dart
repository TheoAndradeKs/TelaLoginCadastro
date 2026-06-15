import 'package:flutter/material.dart';
import './tela_cadastro.dart';
import './tela_home.dart';

class TelaLogin extends StatefulWidget {
  const TelaLogin({super.key});

  @override
  State<TelaLogin> createState() => _TelaLoginState();
}

class _TelaLoginState extends State<TelaLogin> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();

  String mensagemErro = '';


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: SafeArea(
        child: SingleChildScrollView( // Adicionado para evitar erro de overflow se o teclado subir
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.lock,
                  size: 80,
                  color: Colors.blue,
                ),
                const SizedBox(height: 20),
                const Text(
                  'Login',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Digite seu email e senha para acessar o app.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    hintText: 'Digite seu email',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email), // Corrigido de prefix para prefixIcon para alinhar melhor
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: senhaController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Senha',
                    hintText: 'Digite sua senha',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  mensagemErro,
                  style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                
                // --- BOTÃO DE ENTRAR (LOGIN) ---
                ElevatedButton.icon(
                  onPressed: () {
                    String email = emailController.text;
                    String senha = senhaController.text;

                    if (email.isEmpty) {
                      setState(() {
                        mensagemErro = 'Digite seu email';
                      });
                    } else if (!email.contains('@')) {
                      setState(() {
                        mensagemErro = 'Digite um email válido';
                      });
                    } else if (senha.isEmpty) {
                      setState(() {
                        mensagemErro = 'Digite sua senha';
                      });
                    } else {
                      // Se tudo estiver certo, limpa o erro e navega
                      setState(() {
                        mensagemErro = '';
                      });
                      Navigator.push(
                        context,
                        // Ajuste aqui se a sua tela home se chamar TelaHome() em vez de TelaRevisao()
                        MaterialPageRoute(builder: (context) => const TelaHome()),
                      );
                    }
                  },
                  icon: const Icon(Icons.login),
                  label: const Text('Entrar'),
                ),
                
                const SizedBox(height: 15),

                // --- BOTÃO DE CADASTRO ---
                TextButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const TelaCadastro()),
                    );
                  },
                  icon: const Icon(Icons.person_add),
                  label: const Text('Criar conta'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
