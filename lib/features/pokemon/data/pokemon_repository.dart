import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:pokedex/features/detail/data/pokemon_detail_model.dart';

import 'pokemon_model.dart';

class PokemonRepository {
  static const _endpoint = String.fromEnvironment('POKEAPI_URL');

  Future<PokemonListResponse> fetchPokemon() async {
    return PokemonListResponse.fromJson(await _fetchJson(_endpoint));
  }

  Future<PokemonDetailModel> fetchPokemonDetail(String detailUrl) async {
    return PokemonDetailModel.fromJson(await _fetchJson(detailUrl));
  }

  Future<Map<String, dynamic>> _fetchJson(String endpoint) async {
    final uri = Uri.tryParse(endpoint);
    if (uri == null) {
      throw Exception('Invalid API endpoint');
    }

    final response = await http.get(uri).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('Failed to fetch Pokemon');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}
