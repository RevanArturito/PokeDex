part of 'pokemon_detail_bloc.dart';

sealed class PokemonDetailState {
  const PokemonDetailState();
}

final class PokemonDetailInitial extends PokemonDetailState {
  const PokemonDetailInitial();
}

final class PokemonDetailLoadInProgress extends PokemonDetailState {
  const PokemonDetailLoadInProgress();
}

final class PokemonDetailLoadSuccess extends PokemonDetailState {
  const PokemonDetailLoadSuccess(this.pokemon);

  final PokemonDetailModel pokemon;
}

final class PokemonDetailLoadFailure extends PokemonDetailState {
  const PokemonDetailLoadFailure();
}
