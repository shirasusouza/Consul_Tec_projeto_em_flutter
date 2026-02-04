import 'package:flutter/material.dart';

class Apresentacao extends StatefulWidget {
  const Apresentacao({super.key});

  @override
  State<Apresentacao> createState() => _HomeState();
}

class _HomeState extends State<Apresentacao> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('ConsulTec', style: TextStyle(fontSize: 30)),
            SizedBox(height: 20),
            Image.asset(
              'assets/images/logoPng.png', // CAMINHO DA IMAGEM
              height: 150, // ALTURA
              width: 150, // LARGURA
              fit: BoxFit.contain,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/login');
              },
              child: Text("login"),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/cadastroUsuario');
              },
              child: Text("Cadastrar-se"),
            ),
          ],
        ),
      ),
    );
  }
}
