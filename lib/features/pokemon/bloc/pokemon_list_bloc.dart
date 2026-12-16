import 'package:bloc/bloc.dart';

import '../data/pokemon_model.dart';
import '../data/pokemon_repository.dart';

part 'pokemon_list_event.dart';
part 'pokemon_list_state.dart';

class PokemonListBloc extends Bloc<PokemonListEvent, PokemonListState> {
  PokemonListBloc(this._repository) : super(const PokemonListInitial()) {
    on<PokemonListStarted>(_onStarted);
  }

  final PokemonRepository _repository;

  Future<void> _onStarted(
    PokemonListStarted event,
    Emitter<PokemonListState> emit,
  ) async {
    if (state is PokemonListLoadInProgress) return;

    emit(const PokemonListLoadInProgress());

    try {
      final page = await _repository.fetchPokemon();
      emit(PokemonListLoadSuccess(page));
    } catch (error, stackTrace) {
      addError(error, stackTrace);
      emit(const PokemonListLoadFailure());
    }
  }
}
