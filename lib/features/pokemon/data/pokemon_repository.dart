import 'dart:convert';

import 'package:http/http.dart' as http;

import 'pokemon_model.dart';

class PokemonRepository {
  static const _endpoint = String.fromEnvironment('POKEAPI_URL');

  Future<PokemonListResponse> fetchPokemon() async {
    final uri = Uri.tryParse(_endpoint);
    if (uri == null) {
      throw Exception('Invalid API endpoint');
    }

    final response = await http.get(uri).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('Failed to fetch Pokemon');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return PokemonListResponse.fromJson(json);
  }
}
