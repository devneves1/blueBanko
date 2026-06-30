import 'package:banco_digital/main.dart';
import 'package:banco_digital/services/db_service.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const Login());
}

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Projeto Banco',
      debugShowCheckedModeBanner: false,
      home: const Tela(),
    );
  }
}

class Tela extends StatefulWidget {
  const Tela({super.key});

  @override
  State<Tela> createState() => _TelaLogin();
}

class _TelaLogin extends State<Tela> {
  final _emailT = TextEditingController();
  final _senhaT = TextEditingController();
  final _nomeT = TextEditingController();

  bool senhaOculta = true;

  void _logar() async {
    final db = DBService();
    final email = _emailT.text;
    final senha = _senhaT.text;
    final nome = _nomeT.text;

    if (email.isEmpty || senha.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preencha todos os campos!')),
      );
      return;
    }
    if (!email.contains('@') ||
        !email.contains('.') ||
        !email.contains('com')) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('email invalido')));
      return;
    }
    if (senha.length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('senha deve ter ate 8 digitos')),
      );
      return;
    }

    final usuario = await db.buscarUsuario(email, senha);
    if (usuario == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('usuario nao encontrado, faça seu cadastro!'),
        ),
      );
      return;
    }
    Navigator.pushReplacementNamed(
      context,
      '/home',
      arguments: {'id': usuario['usuarios_id'], 'saldo': usuario['saldo'], 'nome': usuario['nome']},
    );
  }

  void _cadastrar() {
    Navigator.pushNamed(context, '/cadastro');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Olá Bem-vindo',
          style: TextStyle(color: Colors.white),
        ),
        titleTextStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        backgroundColor: Color.fromARGB(255, 2, 21, 37),
      ),
      body: Container(
        color: const Color.fromARGB(255, 2, 21, 37),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            Icon(Icons.monetization_on, size: 80, color: Colors.white),

            const SizedBox(height: 30),

            TextFormField(
              controller: _emailT,
              decoration: InputDecoration(
                labelText: 'Email',
                labelStyle: TextStyle(color: Colors.black),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 20),
            TextFormField(
              obscureText: senhaOculta,
              controller: _senhaT,
              decoration: InputDecoration(
                labelText: 'Senha',
                labelStyle: TextStyle(color: Colors.black),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      senhaOculta = !senhaOculta;
                    });
                  },
                  icon: Icon(
                    senhaOculta ? Icons.visibility_off : Icons.visibility,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 45),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  side: BorderSide(color: Colors.white, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: _logar,
                icon: Icon(Icons.login),
                label: const Text('Entrar'),
              ),
            ),
            const SizedBox(height: 15),
            TextButton(onPressed: _cadastrar, child: const Text('Criar conta')),
          ],
        ),
      ),
    );
  }
}
