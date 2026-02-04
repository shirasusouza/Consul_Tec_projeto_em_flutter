import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Consul Tec"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(95.0),
        child: Form(
          child: Column(
            children: [
              Text("Login", style: TextStyle(fontSize: 30, height: 5)),
              TextFormField(
                decoration: InputDecoration(
                  label: Text("Email ou Nome de Usuario"),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                  ),
                ),
              ),
              SizedBox(height: 10),
              TextFormField(
                decoration: InputDecoration(
                  label: Text("Senha"),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                  ),
                ),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/home');
                },
                child: Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
