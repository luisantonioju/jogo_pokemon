import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;

//Classe do Model
class Pokemon {
  final int id;
  final String nome;

  Pokemon({required this.id, required this.nome});

  String get linkImagem =>
      "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png";
}

class TelaJogoPage extends StatefulWidget {
  const TelaJogoPage({super.key});

  @override
  State<TelaJogoPage> createState() => _TelaJogoPageState();
}

class _TelaJogoPageState extends State<TelaJogoPage> {
  final Random sorteador = Random();
  final List<Pokemon> listaDePokemons = [];

  bool carregando = true;
  String? mensagemErro;
  Pokemon? pokemonCorreto;
  Pokemon? pokemonEscolhido;

  List<Pokemon> opcoesDeResposta = [];
  int pontos = 0;
  int recorde = 0;

  @override
  void initState() {
    super.initState();
    buscaPokemonsApi();
  }

  Future<void> buscaPokemonsApi() async {
    setState(() {
      carregando = true;
      mensagemErro = null;
    });

    try {
      final resposta = await http.get(
        Uri.parse('https://pokeapi.co/api/v2/pokemon?limit=151'),
      );

      if (resposta.statusCode != 200) {
        throw Exception('Erro ao carregar ${resposta.statusCode}');
      }

      final dados = jsonDecode(resposta.body);
      final lista = dados['results'] as List;

      listaDePokemons.clear();

      for (int i = 0; i < lista.length; i++) {
        listaDePokemons.add(Pokemon(id: i + 1, nome: lista[i]['name']));
      }

      sortearNovaRodada();
    } catch (e) {
      mensagemErro = 'Não deu para carregar a API: $e';
    }

    setState(() {
      carregando = false;
    });
  }

  void sortearNovaRodada() {
    final sorteados = <Pokemon>[];

    while (sorteados.length < 4) {
      final pokemon =
          listaDePokemons[sorteador.nextInt(listaDePokemons.length)];
      if (!sorteados.contains(pokemon)) {
        sorteados.add(pokemon);
      }
    }

    pokemonCorreto = sorteados[0];
    sorteados.shuffle();
    opcoesDeResposta = sorteados;
    pokemonEscolhido = null;
  }

  void verificarResposta(Pokemon pokemon) {
    if (pokemonEscolhido != null) return;

    setState(() {
      pokemonEscolhido = pokemon;
      if (pokemon == pokemonCorreto) {
        pontos++;
        if (pontos > recorde) {
          recorde = pontos;
        }
      } else {
        pontos = 0;
      }
    });
  }

  Color? corDoBotao(Pokemon pokemon) {
    if (pokemonEscolhido == null) return null;
    if (pokemon == pokemonCorreto) return Colors.green;
    if (pokemon == pokemonEscolhido) return Colors.red;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final bool acertou = pokemonEscolhido == pokemonCorreto;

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
        child: carregando
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : mensagemErro != null
            ? Center(
                child: Column(
                  children: [
                    Text(
                      mensagemErro!,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    FilledButton(
                      onPressed: buscaPokemonsApi,
                      child: const Text('Tentar de Novo'),
                    ),
                  ],
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    "Ponto: $pontos    Recorde: $recorde",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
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
                    child: ColorFiltered(
                      colorFilter: pokemonEscolhido == null
                          ? const ColorFilter.mode(
                              Colors.black,
                              BlendMode.srcIn,
                            )
                          : const ColorFilter.mode(
                              Colors.transparent,
                              BlendMode.dst,
                            ),
                      child: Image.network(pokemonCorreto!.linkImagem),
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),

                  for (final pokemon in opcoesDeResposta) ...[
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: corDoBotao(pokemon),
                      ),
                      onPressed: () => verificarResposta(pokemon),
                      child: Text(pokemon.nome),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],

                  if (pokemonEscolhido != null) ...[
                    Text(
                      acertou
                          ? 'Acertou!'
                          : 'Errou! Era ${pokemonCorreto!.nome}',

                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 30,
                        color: acertou ? Colors.green : Colors.red,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    OutlinedButton(
                      onPressed: () {
                        setState(() {
                          sortearNovaRodada();
                        });
                      },
                      child: const Text('Próximo'),
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}
