import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex/features/pokemon/bloc/pokemon_list_bloc.dart';
import 'package:pokedex/features/pokemon/data/pokemon_repository.dart';
import 'package:pokedex/features/pokemon/view/pokemon_list_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<PokemonRepository>(
      create: (_) => PokemonRepository(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: BlocProvider<PokemonListBloc>(
          create: (context) =>
              PokemonListBloc(RepositoryProvider.of<PokemonRepository>(context))
                ..add(const PokemonListStarted()),
          child: const PokemonListPage(),
        ),
      ),
    );
  }
}
