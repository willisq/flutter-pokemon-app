import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_app/features/pokemon/presentation/bloc/search_pokemon_bloc.dart';
import 'package:pokemon_app/features/pokemon/presentation/widgets/search_pokemon_initial_view.dart';
import 'package:pokemon_app/features/pokemon/presentation/widgets/search_pokemon_success_view.dart';
import 'package:pokemon_app/features/pokemon/presentation/widgets/pokemon_list_view.dart';
import 'package:pokemon_app/features/pokemon/presentation/widgets/search_pokemon_failure_view.dart';
import 'package:pokemon_app/features/pokemon/presentation/widgets/searching_pokemon_view.dart';

class PokemonsScreen extends StatelessWidget {
  const PokemonsScreen({super.key});

  void _getCapturedPokemon(BuildContext context) {
    BlocProvider.of<SearchPokemonBloc>(context).add(OnGetCapturedPokemon());
  }

  void _searchPokemon(BuildContext context) {
    BlocProvider.of<SearchPokemonBloc>(context).add(OnSearchPokemon());
  }

  void _capturePokemon(BuildContext context, SearchPokemonSuccess state) {
    BlocProvider.of<SearchPokemonBloc>(
      context,
    ).add(OnCapturePokemon(pokemon: state.pokemon));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pokemon App')),
      body: BlocBuilder<SearchPokemonBloc, SearchPokemonState>(
        builder: (context, state) {
          switch (state) {
            case SearchPokemonLoading():
              return const SearchingPokemonView();
            case SearchPokemonInitial():
              return SearchPokemonInitialView(
                onSearchPokemonButtonPressed: () =>
                    _getCapturedPokemon(context),
                onGeneratePokemonButtonPressed: () => _searchPokemon(context),
              );

            case SearchPokemonSuccess():
              return SearchPokemonSuccessView(
                pokemon: state.pokemon,
                onSearchPokemonButtonPressed: () => _searchPokemon(context),
                onGetCapturedPokemonButtonPressed: () =>
                    _getCapturedPokemon(context),
                onCapturePokemonButtonPressed: () =>
                    _capturePokemon(context, state),
              );
            case SearchPokemonList():
              return PokemonListView(
                pokemonToShow: state.pokemon,
                onButtonPreseed: () => _searchPokemon(context),
              );
            case SearchPokemonFailure():
              return SearchPokemonFailureView(
                onButtonPressed: () => _searchPokemon(context),
              );
          }
        },
      ),
    );
  }
}
