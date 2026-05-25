import 'package:flutter/material.dart';
import '../widgets/card_icone.dart';

class TelaHome extends StatefulWidget {
  const TelaHome({super.key});

  @override
  State<TelaHome> createState() => _TelaHomeState();
}

class _TelaHomeState extends State<TelaHome> {

  String mensagem = 'Clique em um botão';

  void mudarMensagem(String texto) {
    setState(() {
      mensagem = texto;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu App de Ícones'),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            mensagem = 'Você clicou no botão flutuante';
          });
        },
        child: const Icon(Icons.add),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            const SizedBox(height: 20),

            Text(
              mensagem,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            CardIcone(
              icone: Icons.person,
              titulo: 'Perfil',
              descricao: 'Acesse seu perfil.',
              textoBotao: 'Abrir',
              cor: Colors.blue,
              onPressed: () {
                mudarMensagem('Você clicou em Perfil');
              },
            ),

            CardIcone(
              icone: Icons.settings,
              titulo: 'Configurações',
              descricao: 'Altere as configurações.',
              textoBotao: 'Configurar',
              cor: Colors.orange,
              onPressed: () {
                mudarMensagem('Você clicou em Configurações');
              },
            ),

            CardIcone(
              icone: Icons.favorite,
              titulo: 'Favoritos',
              descricao: 'Veja seus favoritos.',
              textoBotao: 'Ver',
              cor: Colors.red,
              onPressed: () {
                mudarMensagem('Você clicou em Favoritos');
              },
            ),

            CardIcone(
              icone: Icons.message,
              titulo: 'Mensagens',
              descricao: 'Confira suas mensagens.',
              textoBotao: 'Abrir',
              cor: Colors.green,
              onPressed: () {
                mudarMensagem('Você clicou em Mensagens');
              },
            ),

            const SizedBox(height: 30),

            const Text(
              'Aluno: Seu Nome',
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}