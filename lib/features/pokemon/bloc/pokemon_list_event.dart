part of 'pokemon_list_bloc.dart';

sealed class PokemonListEvent {
  const PokemonListEvent();
}

final class PokemonListStarted extends PokemonListEvent {
  const PokemonListStarted();
}
