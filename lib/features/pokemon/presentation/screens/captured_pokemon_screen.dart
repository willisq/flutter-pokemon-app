import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_app/features/pokemon/presentation/bloc/search_pokemon_bloc.dart';
import 'package:pokemon_app/features/pokemon/presentation/widgets/pokemon_list_view.dart';
import 'package:pokemon_app/features/pokemon/presentation/widgets/searching_pokemon_view.dart';
import 'package:pokemon_app/features/pokemon/presentation/widgets/search_pokemon_failure_view.dart';

class CapturedPokemonScreen extends StatefulWidget {
  const CapturedPokemonScreen({super.key});

  @override
  State<CapturedPokemonScreen> createState() => _CapturedPokemonScreenState();
}

class _CapturedPokemonScreenState extends State<CapturedPokemonScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      BlocProvider.of<SearchPokemonBloc>(context).add(OnGetCapturedPokemon());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchPokemonBloc, SearchPokemonState>(
      builder: (context, state) {
        switch (state) {
          case SearchPokemonLoading():
            return const SearchingPokemonView();
          case SearchPokemonList():
            if (state.pokemon.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.catching_pokemon,
                      size: 80,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Aún no has capturado ningún Pokémon.',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => BlocProvider.of<SearchPokemonBloc>(
                        context,
                      ).add(OnGetCapturedPokemon()),
                      child: const Text('Recargar Pokémon capturados'),
                    ),
                  ],
                ),
              );
            }
            return PokemonListView(pokemonToShow: state.pokemon);
          case SearchPokemonFailure():
            return SearchPokemonFailureView(
              onButtonPressed: () =>
                  BlocProvider.of<SearchPokemonBloc>(context)
                      .add(OnGetCapturedPokemon()),
            );
          default:
            return const SearchingPokemonView();
        }
      },
    );
  }
}
