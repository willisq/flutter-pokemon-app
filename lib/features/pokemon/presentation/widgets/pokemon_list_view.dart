import 'package:flutter/material.dart';
import 'package:pokemon_app/features/pokemon/domain/entities/pokemon.dart';
import 'package:pokemon_app/features/pokemon/presentation/widgets/pokemon_card.dart';

class PokemonListView extends StatelessWidget {
  final List<Pokemon> pokemonToShow;

  const PokemonListView({
    super.key,
    required this.pokemonToShow,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount:
                    MediaQuery.of(context).orientation == Orientation.landscape
                    ? 4
                    : 2,
                childAspectRatio: 1.2,
              ),
              itemCount: pokemonToShow.length,
              itemBuilder: (context, index) =>
                  PokemonCard(pokemon: pokemonToShow[index]),
            ),
          ),
        ],
      ),
    );
  }
}
