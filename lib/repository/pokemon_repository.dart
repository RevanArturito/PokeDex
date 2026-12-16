import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/pokemon_model.dart';

class PokemonRepository {
  static const _endpoint = String.fromEnvironment('POKEAPI_URL');

  Future<PokemonListResponse> fetchPokemon() async {
    final uri = Uri.tryParse(_endpoint);
    if (uri == null ||
        uri.host.isEmpty ||
        (uri.scheme != 'http' && uri.scheme != 'https')) {
      throw StateError(
        'Set POKEAPI_URL to a valid HTTP(S) URL and run Flutter with '
        '--dart-define-from-file=.env.',
      );
    }

    final response = await http.get(uri).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('Failed to fetch Pokémon: HTTP ${response.statusCode}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return PokemonListResponse.fromJson(json);
  }
}
