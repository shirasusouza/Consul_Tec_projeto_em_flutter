import 'package:estudar_flutter/theme/theme.dart';
import 'package:estudar_flutter/theme/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Bem-vindo ao Consultorio')),
      drawer: Drawer(
        child: ListView(
          children: [
            SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.calendar_month_rounded),
              label: Text('Agendar Consulta'),
            ),
            SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: () {},
              label: Text('Consultas'),
              icon: Icon(Icons.calendar_today_rounded),
            ),
            SizedBox(height: 10),
            ElevatedButton(onPressed: () {}, child: Text('Configuração')),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/');
              },
              child: Text('logout'),
            ),
            SizedBox(height: 10),
            ListTile(
              leading: Icon(
                Provider.of<ThemeProvider>(context, listen: true).themeData ==
                        darkMode
                    ? Icons.dark_mode_rounded
                    : Icons.light_mode_rounded,
                // color: Theme.of(context).colorScheme.primary,
              ),
              title: Text(
                Provider.of<ThemeProvider>(context, listen: true).themeData ==
                        darkMode
                    ? 'Tema escuro'
                    : 'Tema claro',
              ),
              trailing: Switch(
                value:
                    Provider.of<ThemeProvider>(
                      context,
                      listen: true,
                    ).themeData ==
                    darkMode,
                onChanged: (bool value) {
                  Provider.of<ThemeProvider>(
                    context,
                    listen: false,
                  ).toggleTheme();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
