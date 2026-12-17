part of 'pokemon_detail_bloc.dart';

sealed class PokemonDetailEvent {
  const PokemonDetailEvent();
}

final class PokemonDetailStarted extends PokemonDetailEvent {
  const PokemonDetailStarted();
}
