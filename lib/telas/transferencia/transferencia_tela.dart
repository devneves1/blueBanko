import 'package:banco_digital/main.dart';
import 'package:banco_digital/telas/login/login_tela.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:banco_digital/services/db_service.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const Transf());
}

class Transf extends StatelessWidget {
  const Transf({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Projeto Banco',
      debugShowCheckedModeBanner: false,
      home: const TelaTF(),
    );
  }
}

class TelaTF extends StatefulWidget {
  const TelaTF({super.key});

  @override
  State<TelaTF> createState() => _TelaTransf();
}

class _TelaTransf extends State<TelaTF> {
  bool _transferenciaFeita = false;
  String _chaveReal = '';
  double _valorReal = 0.0;
  String _dataReal = '';
  double _novoSaldo = 0.0;
  int _usuarios_id = 0;
  String _nome = '';
  Map? _argumentos;
  double _saldo = 0.0;

  final _db = DBService();
  final _chavePix = TextEditingController();
  final _valorPix = TextEditingController();

  void _transferir(BuildContext context) async {
    final argumentos = ModalRoute.of(context)!.settings.arguments as Map;
    final saldo = argumentos['saldo'];
    final usuarios_id = argumentos['id'];

    final chave = _chavePix.text;

    if (_valorPix.text.isEmpty || _valorPix.text == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Preencha todos os dados')));
      return;
    }
    double valor = double.parse(_valorPix.text);

    if (chave.isEmpty || valor < 0 || valor == 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Preencha todos os dados')));
      return;
    }

    if (valor > saldo) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('saldo insuficiente')));
      return;
    }

    double novoSaldo = saldo - valor;

    String data = DateTime.now().toString();

    await _db.inserirTransferencia(chave, valor, data, usuarios_id);
    await _db.atualizarSaldo(usuarios_id, novoSaldo);

    setState(() {
      _transferenciaFeita = true;
      _chaveReal = chave;
      _valorReal = valor;
      _dataReal = data;
      _novoSaldo = novoSaldo;
    });

    Share.share(
      "------BlueBanko------" +
          "Transferencia realizada!" +
          "Chave Pix: $chave" +
          "Valor: $valor" +
          "Data: $data",
    );
  }

  void _qrCode() async {
    final camera = ImagePicker();

    final cameraR = await camera.pickImage(source: ImageSource.camera);
  }

  /*
  void _irHome(BuildContext context) {
    Navigator.pushReplacementNamed(
      context,
      '/home',
      arguments: {
        'id': _usuarios_id,
        'saldo': _novoSaldo,
        'nome': _argumentos!['_nome'],
      },
    );
    
  */

  @override
  Widget build(BuildContext context) {
    _argumentos = ModalRoute.of(context)!.settings.arguments as Map;
    _usuarios_id = _argumentos!['id'];
    _saldo = _argumentos!['saldo'];
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Card(
          color: Colors.white,
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Expanded(
                    child: TextField(
                      controller: _chavePix,
                      decoration: InputDecoration(labelText: 'Chave pix'),
                    ),
                    ),

                    IconButton(
                      onPressed: () => _qrCode(),
                      icon: Icon(Icons.qr_code_scanner),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                TextField(
                  keyboardType: TextInputType.number,
                  controller: _valorPix,
                  decoration: InputDecoration(labelText: 'Valor'),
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
                          backgroundColor: Color.fromARGB(255, 2, 21, 37),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () => _transferir(context),
                        icon: Icon(Icons.pix),
                        label: const Text('Transferir'),
                      ),
                    ),

                    const SizedBox(height: 20),

                    /*
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(255, 2, 21, 37),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () => _irHome(context),
                        icon: Icon(Icons.home),
                        label: const Text('Início'),
                      ),
                    ),
                        */
                    const SizedBox(height: 20),

                    if (_transferenciaFeita)
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(255, 2, 21, 37),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () => Share.share,
                        icon: Icon(Icons.share),
                        label: const Text('compartilhar'),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
