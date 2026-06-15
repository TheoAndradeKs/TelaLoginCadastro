
import 'package:flutter/material.dart';

class TelaHome extends StatelessWidget {
  const TelaHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.info,
                size: 80,
                color: Colors.amber,
              ), 


              const SizedBox(height: 10),
              
              const Text(
                'Bem vindo a tela home!',
                textAlign: TextAlign.center,
              ), 
              
              const SizedBox(height: 20),
              
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context); // volta para a página anterior
                },
                icon: const Icon(Icons.arrow_back),
                label: const Text('Login'),
              ), 
            ],
          ), 
        ), 
      ), 
    ); 
  }
}
