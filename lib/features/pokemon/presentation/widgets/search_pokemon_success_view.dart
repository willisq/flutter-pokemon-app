import 'package:flutter/material.dart';
import 'package:pokemon_app/features/pokemon/domain/entities/pokemon.dart';
import 'package:pokemon_app/features/pokemon/presentation/widgets/pokemon_card.dart';

class SearchPokemonSuccessView extends StatelessWidget {
  final Pokemon pokemon;
  final VoidCallback onSearchPokemonButtonPressed;
  final VoidCallback onGetCapturedPokemonButtonPressed;
  final VoidCallback onCapturePokemonButtonPressed;

  const SearchPokemonSuccessView({
    super.key,
    required this.pokemon,
    required this.onSearchPokemonButtonPressed,
    required this.onGetCapturedPokemonButtonPressed,
    required this.onCapturePokemonButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          PokemonCard(pokemon: pokemon),
          TextButton(
            onPressed: onSearchPokemonButtonPressed,
            child: const Text('Generar otro pokemon aleatorio'),
          ),
          TextButton(
            onPressed: onGetCapturedPokemonButtonPressed,
            child: const Text('Ver mis pokemones capturados'),
          ),
          TextButton(
            onPressed: onCapturePokemonButtonPressed,
            child: Text('Capturar a ${pokemon.name}'),
          ),
        ],
      ),
    );
  }
}
