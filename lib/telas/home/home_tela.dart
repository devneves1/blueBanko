import 'package:banco_digital/main.dart';
import 'package:flutter/material.dart';
import 'package:banco_digital/services/db_service.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const Home());
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'projeto banco',
      debugShowCheckedModeBanner: false,
      home: TelaH(),
    );
  }
}

/*
void _logarTransf(BuildContext context, id, saldo) {
  //final db = DBService();
  //final argumentos = ModalRoute.of(context)!.settings.arguments as Map;
  //final id = argumentos['id'];
  //final saldo = argumentos['saldo'];
  // print('botao clicado - id: $id, saldo> $saldo');

  Navigator.pushNamed(
    context,
    '/transferencia',
    arguments: {'id': id, 'saldo': saldo},
  );
}
*/

void _logarCota(BuildContext context) {
  Navigator.pushNamed(context, '/cotacao');
}

class TelaH extends StatefulWidget {
  TelaH({super.key});

  @override
  State<TelaH> createState() => _TelaReal();
}

class _TelaReal extends State<TelaH> {
  bool _saldoOculta = true;
  int _id = 0;
  double _saldo = 0.0;
  String _nome = '';

  void _logarTransf(BuildContext context, id, saldo) {
  
  Navigator.pushNamed(
    context,
    '/transferencia',
    arguments: {'id': id, 'saldo': saldo},
  );
}

  void _mostrarSaldo() async {
    final db = DBService();
  }

  @override
  Widget build(BuildContext context) {
    final argumentos = ModalRoute.of(context)!.settings.arguments as Map;
    _id = argumentos['id'];
    _saldo = argumentos['saldo'];
    _nome = argumentos['nome'];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Olá, $_nome',
          style: TextStyle(color: const Color.fromARGB(255, 2, 21, 37)),
        ),
      ),
      body: Card(
        color: Colors.white,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadiusDirectional.circular(20),
          ),
          padding: EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 150,
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 2, 21, 37),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Saldo disponivel:",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),

                    SizedBox(height: 50),

                    Row(
                      children: [
                        Text(
                          _saldoOculta
                              ? 'R\$' + _saldo.toString()
                              : 'R\$' + '****',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 30,
                            color: Colors.white,
                            
                          ),
                        ),

                        IconButton(
                          onPressed: () {
                            setState(() => _saldoOculta = !_saldoOculta);
                          },
                          icon: Icon(
                            _saldoOculta
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const SizedBox(height: 40),

                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _logarTransf(context, _id, _saldo);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 2, 21, 37),
                        foregroundColor: Colors.white,
                      ),
                      icon: Icon(Icons.send),
                      label: const Text('Transferência'),
                    ),
                  ),

                  const SizedBox(height: 40),

                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _logarCota(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 2, 21, 37),
                        foregroundColor: Colors.white,
                      ),
                      icon: Icon(Icons.currency_exchange),
                      label: const Text('Cotação'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
