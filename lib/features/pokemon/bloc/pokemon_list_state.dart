part of 'pokemon_list_bloc.dart';

sealed class PokemonListState {
  const PokemonListState();
}

final class PokemonListInitial extends PokemonListState {
  const PokemonListInitial();
}

final class PokemonListLoadInProgress extends PokemonListState {
  const PokemonListLoadInProgress();
}

final class PokemonListLoadSuccess extends PokemonListState {
  const PokemonListLoadSuccess(this.page);

  final PokemonListResponse page;
}

final class PokemonListLoadFailure extends PokemonListState {
  const PokemonListLoadFailure();
}
