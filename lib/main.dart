import 'package:estudar_flutter/screens/cadastro_usuarios.dart';
import 'package:estudar_flutter/screens/apresentacao.dart';
import 'package:estudar_flutter/screens/home.dart';
import 'package:estudar_flutter/screens/login.dart';
import 'package:estudar_flutter/theme/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ConsulTec',
      debugShowCheckedModeBanner: false,
      routes: {
        '/': (context) => Apresentacao(),
        '/login': (context) => Login(),
        '/cadastroUsuario': (context) => CadastroUsuarios(),
        '/home': (context) => Home(),
      },
      initialRoute: '/',
      // home: const Home(),
      theme: Provider.of<ThemeProvider>(context).themeData,
    );
  }
}
