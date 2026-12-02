import 'package:flutter/material.dart';
import 'package:jogo_pokemon/tela_jogo_page.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quem é esse Pokémon?',
      theme: ThemeData(colorSchemeSeed: Colors.red, useMaterial3: true),
      home: TelaJogoPage(),
    ),
  );
}
