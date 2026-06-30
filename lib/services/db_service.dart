import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBService {
  Future<Database> abrirBanco() async {
    final caminho = await getDatabasesPath();
    final path = join(caminho, 'banco.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        db.execute(
          'CREATE TABLE usuarios( usuarios_id INTEGER PRIMARY KEY AUTOINCREMENT, nome TEXT, email TEXT, senha TEXT, saldo REAL DEFAULT 100.0)',
        );
        db.execute(
          'CREATE TABLE transferencias( transf_id INTEGER PRIMARY KEY AUTOINCREMENT, chave_pix TEXT, valor REAL, data TEXT, usuarios_id INTEGER, FOREIGN KEY(usuarios_id) REFERENCES usuarios(usuarios_id))',
        );
      },
    );
  }

  Future<void> inserirTransferencia(
    String chave_pix,
    double valor,
    String data,
    int usuarios_id,
  ) async {
    Database _db = await abrirBanco();

    await _db.insert('transferencias', {
      'chave_pix': chave_pix,
      'valor': valor,
      'data': data,
      'usuarios_id': usuarios_id,
    });
  }

  Future<List<Map<String, dynamic>>> buscarTransferencias() async {
    Database _db = await abrirBanco();

    return await _db.rawQuery('SELECT * FROM transferencias');
  }

  Future<void> atualizarSaldo(int usuarios_id, double novoSaldo) async {
    Database _db = await abrirBanco();

    await _db.rawUpdate('UPDATE usuarios SET saldo = ? WHERE usuarios_id = ?', [
      novoSaldo,
      usuarios_id,
    ]);
  }

  Future<int> inserirUsuario(
    String nome,
    String email,
    String senha,
    double saldo,
  ) async {
    Database _db = await abrirBanco();
    return await _db.insert('usuarios', {
      'nome': nome,
      'email': email,
      'senha': senha,
      'saldo': 100.0,
    });
  }

  Future<Map<String, dynamic>?> buscarUsuario(
    String email,
    String senha,
  ) async {
    Database _db = await abrirBanco();
    final usuario = await _db.rawQuery(
      'SELECT * FROM usuarios WHERE email = ? AND senha = ?',
      [email, senha],
    );

    if (usuario.isEmpty) {
      return null;
    }
    return usuario.first;
  }
}
