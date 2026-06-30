import 'package:banco_digital/telas/cadastro/cadastro_tela.dart';
import 'package:flutter/material.dart';
import 'package:banco_digital/telas/transferencia/transferencia_tela.dart';
import 'package:banco_digital/telas/cotacao/cotacao_tela.dart';
import 'package:banco_digital/telas/home/home_tela.dart';
import 'package:banco_digital/telas/login/login_tela.dart';

//BlueBanko
//Integrantes:
//Daniel Batista Queiroz das Neves 04198142
//Israel Siqueira Miranda 04177533
//Julia Caroline De Moura Barbosa 04191539

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      initialRoute: '/login',
      routes: {
        '/login': (context) => Tela(),
        '/home': (context) => TelaH(),
        '/transferencia': (context) => TelaTF(),
        '/cotacao': (context) => TelaC(),
        '/cadastro': (context) => TelaCAD(),
      },
    );
  }
}
