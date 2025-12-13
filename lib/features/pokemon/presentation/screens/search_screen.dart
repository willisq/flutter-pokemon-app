import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_app/features/pokemon/presentation/bloc/search_pokemon_bloc.dart';
import 'package:pokemon_app/features/pokemon/presentation/widgets/search_pokemon_initial_view.dart';
import 'package:pokemon_app/features/pokemon/presentation/widgets/search_pokemon_success_view.dart';
import 'package:pokemon_app/features/pokemon/presentation/widgets/search_pokemon_failure_view.dart';
import 'package:pokemon_app/features/pokemon/presentation/widgets/searching_pokemon_view.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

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
    return BlocBuilder<SearchPokemonBloc, SearchPokemonState>(
      builder: (context, state) {
        switch (state) {
          case SearchPokemonLoading():
            return const SearchingPokemonView();
          case SearchPokemonInitial():
            return SearchPokemonInitialView(
              onGeneratePokemonButtonPressed: () => _searchPokemon(context),
            );
          case SearchPokemonSuccess():
            return SearchPokemonSuccessView(
              pokemon: state.pokemon,
              onSearchPokemonButtonPressed: () => _searchPokemon(context),
              onCapturePokemonButtonPressed: () =>
                  _capturePokemon(context, state),
            );
          case SearchPokemonFailure():
            return SearchPokemonFailureView(
              onButtonPressed: () => _searchPokemon(context),
            );
          default:
            return SearchPokemonInitialView(
              onGeneratePokemonButtonPressed: () => _searchPokemon(context),
            );
        }
      },
    );
  }
}
