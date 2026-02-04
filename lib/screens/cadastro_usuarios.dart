import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CadastroUsuarios extends StatefulWidget {
  const CadastroUsuarios({super.key});

  @override
  State<CadastroUsuarios> createState() => _CadastroUsuariosState();
}

class _CadastroUsuariosState extends State<CadastroUsuarios> {
  final TextEditingController _dataController = TextEditingController();
  final DateFormat _dateFormat = DateFormat();
  @override
  void dispose() {
    _dataController.dispose();
    super.dispose;
  }

  void _applyDateMask(String value) {
    final text = value.replaceAll(RegExp(r'[^0-9]'), '');

    if (text.length <= 8) {
      String formatted = '';

      for (var i = 0; i < text.length; i++) {
        if (i == 2 || i == 4) {
          formatted += '/';
        }
        formatted += text[i];
      }
      _dataController.value = _dataController.value.copyWith(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }
  }

  // ignore: unused_element
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      locale: const Locale('pt', 'br'),
    );
    if (picked != null) {
      final formattedDate = _dateFormat.format(picked);
      _dataController.text = formattedDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Agenda de Alugueis"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(90.0),
        child: Form(
          child: Column(
            children: [
              Text("Cadastro", style: TextStyle(fontSize: 30)),
              TextFormField(
                decoration: InputDecoration(
                  label: Text("Email"),
                  disabledBorder: OutlineInputBorder(),
                  icon: Icon(Icons.email_outlined),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                decoration: InputDecoration(
                  label: Text("Nome de Usuario"),
                  disabledBorder: OutlineInputBorder(),
                  icon: Icon(Icons.person),
                ),
              ),
              SizedBox(height: 10),
              TextFormField(
                decoration: InputDecoration(
                  label: Text("Senha"),
                  icon: Icon(Icons.password),
                  disabledBorder: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                decoration: InputDecoration(
                  label: Text("Confirmar senha"),
                  icon: Icon(Icons.password),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _dataController,
                decoration: InputDecoration(
                  icon: Icon(Icons.calendar_month_outlined),
                  label: Text('Data de Nascimento'),
                  disabledBorder: OutlineInputBorder(),
                  hintText: 'DD/MM/AAAA',
                ),
                keyboardType: TextInputType.datetime,
                onChanged: _applyDateMask,
                maxLength: 10,
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.popAndPushNamed(context, '/');
                },
                child: Text("Cadastrar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
