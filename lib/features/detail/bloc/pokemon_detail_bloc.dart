import 'package:bloc/bloc.dart';
import 'package:pokedex/features/pokemon/data/pokemon_repository.dart';

import '../data/pokemon_detail_model.dart';

part 'pokemon_detail_event.dart';
part 'pokemon_detail_state.dart';

class PokemonDetailBloc extends Bloc<PokemonDetailEvent, PokemonDetailState> {
  PokemonDetailBloc(this._repository, this._detailUrl)
    : super(const PokemonDetailInitial()) {
    on<PokemonDetailStarted>(_onStarted);
  }

  final PokemonRepository _repository;
  final String _detailUrl;

  Future<void> _onStarted(
    PokemonDetailStarted event,
    Emitter<PokemonDetailState> emit,
  ) async {
    if (state is PokemonDetailLoadInProgress) return;

    emit(const PokemonDetailLoadInProgress());

    try {
      final pokemon = await _repository.fetchPokemonDetail(_detailUrl);
      emit(PokemonDetailLoadSuccess(pokemon));
    } catch (error, stackTrace) {
      addError(error, stackTrace);
      emit(const PokemonDetailLoadFailure());
    }
  }
}
