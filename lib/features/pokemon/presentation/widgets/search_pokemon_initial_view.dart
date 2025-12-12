import 'package:flutter/material.dart';

class SearchPokemonInitialView extends StatelessWidget {
  final VoidCallback onSearchPokemonButtonPressed;
  final VoidCallback onGeneratePokemonButtonPressed;

  const SearchPokemonInitialView({
    super.key,
    required this.onSearchPokemonButtonPressed,
    required this.onGeneratePokemonButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextButton(
            onPressed: onGeneratePokemonButtonPressed,
            child: const Text('Generar pokemon aleatorio'),
          ),
          TextButton(
            onPressed: onSearchPokemonButtonPressed,
            child: const Text('Ver mis pokemones capturados'),
          ),
        ],
      ),
    );
  }
}
