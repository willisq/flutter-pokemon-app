import 'package:flutter/material.dart';

class SearchPokemonFailureView extends StatelessWidget {
  final VoidCallback onButtonPressed;

  const SearchPokemonFailureView({super.key, required this.onButtonPressed});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Ah ocurrido un error, ¿que te parece si lo intentamos de nuevo?',
          ),
          TextButton(
            onPressed: onButtonPressed,
            child: const Text('Volver y generar pokemon'),
          ),
        ],
      ),
    );
  }
}
