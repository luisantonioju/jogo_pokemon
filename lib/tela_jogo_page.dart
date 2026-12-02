import 'package:flutter/material.dart';

class TelaJogoPage extends StatefulWidget {
  const TelaJogoPage({super.key});

  @override
  State<TelaJogoPage> createState() => _TelaJogoPageState();
}

class _TelaJogoPageState extends State<TelaJogoPage> {
  static const String linkImagem =
      "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/25.png";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Quem é esse Pokémon?',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Ponto: 0  Recorde: 0",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.purple,
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            SizedBox(
              height: 220,
              child: Image.network(linkImagem),
            ),
            FilledButton(
              onPressed: () {},
              child: const Text('Bulbasaur'),
            ),
            const SizedBox(
              height: 10,
            ),
            FilledButton(
              onPressed: () {},
              child: const Text('Charmander'),
            ),
            const SizedBox(
              height: 10,
            ),
            FilledButton(
              onPressed: () {},
              child: const Text('Pikachu'),
            ),
            const SizedBox(
              height: 10,
            ),
            FilledButton(
              onPressed: () {},
              child: const Text('Squirtle'),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text(
              'Acertou!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.green,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            OutlinedButton(
              onPressed: () {},
              child: const Text('Próximo'),
            ),
          ],
        ),
      ),
    );
  }
}
