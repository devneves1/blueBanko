import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const Cot());
}

class Cot extends StatelessWidget {
  const Cot({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'projeto banco',
      debugShowCheckedModeBanner: false,
      home: const TelaC(),
    );
  }
}

class TelaC extends StatefulWidget {
  const TelaC({super.key});

  @override
  State<TelaC> createState() => _TelaCOT();
}

class _TelaCOT extends State<TelaC> {
  double bitcoin = 0.0;
  double dolar = 0.0;
  double euro = 0.0;
  String _moedaSelecionada = 'dolar';
  final _valorMoeda = TextEditingController();
  double _valorReal = 0;

  Future<void> _cotacao() async {
    final url = Uri.parse('https://api.hgbrasil.com/finance?key=a276b6a1');

    http.Response resp = await http.get(url);
    print(resp.body);

    if (resp.statusCode == 200) {
      final dados = jsonDecode(resp.body);
      setState(() {
        dolar = dados['results']['currencies']['USD']['buy'];
        euro = dados['results']['currencies']['EUR']['buy'];
        bitcoin = dados['results']['currencies']['BTC']['buy'];
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _cotacao();
  }

  void _conversao(novaMoeda) {
    if (_valorMoeda.text.isEmpty) {
      return;
    }
    double valor = double.parse(_valorMoeda.text);

    if (_moedaSelecionada == 'dolar') {
      setState(() {
        _valorReal = valor / dolar;
      });
    }
    if (_moedaSelecionada == 'euro') {
      setState(() {
        _valorReal = valor / euro;
      });
    }
    if (_moedaSelecionada == 'bitcoin') {
      setState(() {
        _valorReal = valor / bitcoin;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Card(
              color: Color.fromARGB(255, 2, 21, 37),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('R\$ $dolar', style: TextStyle(color: Colors.white)),
                    Text('\$', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ),

            Card(
              color: Color.fromARGB(255, 2, 21, 37),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('R\$ $euro', style: TextStyle(color: Colors.white)),
                    Text('€', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ),

            Card(
              color: Color.fromARGB(255, 2, 21, 37),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('R\$ $bitcoin', style: TextStyle(color: Colors.white)),
                    Text('₿', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Column(
              children: [
                TextFormField(
                  controller: _valorMoeda,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: 'Valor'),
                  onChanged: (valor) {
                    _conversao(_moedaSelecionada);
                  },
                ),

                    const SizedBox(height: 20),


                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _moedaSelecionada == 'dolar'
                          ? Colors.white
                          : Color.fromARGB(255, 2, 21, 37),
                          foregroundColor: _moedaSelecionada == 'dolar'
                          ? Color.fromARGB(255, 2, 21, 37)
                          : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                         onPressed: () {
                          setState(() => _moedaSelecionada = 'dolar');
                        },
                        label: const Text('Dólar'),
                      ),
                    ),

                    const SizedBox(height: 20),

                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _moedaSelecionada == 'euro'
                          ? Colors.white
                          :Color.fromARGB(255, 2, 21, 37),
                          foregroundColor: _moedaSelecionada == 'euro'
                          ? Color.fromARGB(255, 2, 21, 37)
                          : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          setState(() => _moedaSelecionada = 'euro');
                        },
                        label: const Text('Euro'),
                      ),
                    ),

                    const SizedBox(height: 20),

                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _moedaSelecionada == 'bitcoin'
                              ? Colors.white
                              : Color.fromARGB(255, 2, 21, 37),
                          
                          foregroundColor: _moedaSelecionada == 'bitcoin'
                          ? Color.fromARGB(255, 2, 21, 37)
                          : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          setState(() => _moedaSelecionada = 'bitcoin');
                        },
                        label: const Text('Bitcoin'),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Text('Resultado: $_valorReal'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
