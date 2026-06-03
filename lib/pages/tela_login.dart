import 'package:flutter/material.dart';
import './tela_Revisao.dart';

class TelaLogin extends StatefulWidget {
  const TelaLogin({super.key});

  @override
  State<TelaLogin> createState() => _TelaLoginState();
}

class _TelaLoginState extends State<TelaLogin> {
  final TextEditingController emailController =
      TextEditingController(); //Controla o campo de email
  final TextEditingController senhaController =
      TextEditingController(); //Controla o campo de senha

  String mensagemErro =
      ''; //Guarda a mensagem de erro que pode aparecer na tela

  bool emailValido(String email) {
    final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$'); //A tabela regex nada mais é que a validacao dos caracteres, para ver se esta tudo correto
    return regex.hasMatch(email);
  }


//r'^[\w\.-]+@[\w\.-]+\.\w+$' é o Texto antes do @
//+@ o Simbolo
//[\w\.-] Texto depois do @
//\.\w+$ essa parte é o .COM


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: SafeArea(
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
                'Tela de Login',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Digite seu email e senha para acessar o app.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
              TextField(
                //TextField é oque utilizamos para o usuario poder escrever
                controller:
                    emailController, //Controller liga o campo controlador (que criamos no comeco da lasse telaloginstate)
                keyboardType: TextInputType
                    .emailAddress, //Ativando o teclado e definindo o seu tipo
                decoration: const InputDecoration(
                  //InputDecoration podemos colocar um exemplo para o usuario, como o nome do textfield, e o hintText
                  labelText: 'Email', //Texto principal dentro do campo
                  hintText: 'Digite seu email', //Dica dentro do campo
                  border: OutlineInputBorder(),
                  prefix: Icon(Icons.email),
                ),
              ),
              TextField(
                controller: senhaController,
                obscureText: true, //Faz o texto ficar escondido
                decoration: const InputDecoration(
                    labelText: 'Senha',
                    hintText: 'Digite sua senha',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock)),
              ),
              const SizedBox(height: 15),
              Text(
                mensagemErro, //String que declaramos la em cima, e iremos adicionar a mensagem de erro
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () {
                  String email = emailController.text;
                  String senha = senhaController.text;

                  if (!emailValido(email)) {
                    setState(() {
                      mensagemErro = 'Digite um email válido';
                    });
                  } else if (senha.isEmpty) {
                    setState(() {
                      mensagemErro = 'Digite sua senha';
                    });
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TelaRevisao(),
                      ),
                    );
                  }
                },
                icon: const Icon(Icons.login),
                label: const Text('Entrar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
