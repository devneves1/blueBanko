import 'package:banco_digital/main.dart';
import 'package:banco_digital/services/db_service.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const Cadastro());
}

class Cadastro extends StatelessWidget {
  const Cadastro({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Projeto Banco',
      debugShowCheckedModeBanner: false,
      home: const TelaCAD(),
    );
  }
}

class TelaCAD extends StatefulWidget {
  const TelaCAD({super.key});

  @override
  State<TelaCAD> createState() => _TelaCadastro();
}

class _TelaCadastro extends State<TelaCAD> {
  final _db = DBService();
  final _nomeC = TextEditingController();
  final _emailC = TextEditingController();
  final _senhaC = TextEditingController();

  bool senhaOculta = true;

  void _cadastrar() async{
    final nome = _nomeC.text;
    final email = _emailC.text;
    final senha = _senhaC.text;

    if (nome.isEmpty || email.isEmpty || senha.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preencha todos os campos!')),
      );
      return;
    }
    if (!email.contains('@') || !email.contains('.com')) {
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

   // print('antes do insert');
    final id = await _db.inserirUsuario (nome, email, senha, 100.0);
    Navigator.pushReplacementNamed(
      context,
      '/home',
      arguments: {'id': id, 'saldo': 100.0, 'nome': nome},
    );
     //print('dps do insert - id: $id');
  }
 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Olá Bem-vindo',
       style: TextStyle(color: Colors.white)),
       titleTextStyle: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 22
       ),
      backgroundColor: Color.fromARGB(255, 2, 21, 37),
      ),
      body: Container(
        color: const Color.fromARGB(255, 2, 21, 37),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             Icon(
              Icons.monetization_on,
              size: 80,
              color: Colors.white,
            ),

            const SizedBox(height: 30),

            TextFormField(
              controller: _nomeC,
              decoration: InputDecoration(
                labelText: 'Nome',
              labelStyle: TextStyle(color: Colors.black),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10)
              )
            ),
            keyboardType: TextInputType.emailAddress,

            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _emailC,
              decoration: InputDecoration(
                labelText: 'Email',
                labelStyle: TextStyle(color: Colors.black),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                )
                ),
                
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 20),
            TextFormField(
              obscureText: senhaOculta,
              controller: _senhaC,
              decoration: InputDecoration(
                labelText: 'Senha',
                labelStyle: TextStyle(color: Colors.black),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      senhaOculta = false;
                    });
                  },
                  icon: Icon(
                    senhaOculta ? Icons.visibility_off : Icons.visibility,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 45),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                side: BorderSide(color: Colors.white, width: 2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)
                ),
              ),
              onPressed: _cadastrar,
              icon: Icon(Icons.login),
              label: const Text('Cadastrar'),
            ),
          ],
        ),
      ),
    );
  }
}
