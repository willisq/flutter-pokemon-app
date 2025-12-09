import 'package:pokemon_app/core/failures.dart';
import 'package:pokemon_app/features/pokemon/data/models/pokemon_model.dart';
import 'package:pokemon_app/features/pokemon/domain/entities/pokemon.dart';
import 'package:hive_flutter/hive_flutter.dart';

abstract class PokemonLocalDataSource {
  Future<bool> capturePokemon(Pokemon pokemon);
  Future<List<Pokemon>> getCapturedPokemonList();
}

class HivePokemonLocalDataSourceImpl extends PokemonLocalDataSource {
  HivePokemonLocalDataSourceImpl() {
    Hive.initFlutter();
  }

  @override
  Future<bool> capturePokemon(Pokemon pokemon) async {
    try {
      Box<dynamic> box = await Hive.openBox('pokemon');
      box.put(pokemon.id, PokemonModel.fromEntity(pokemon).toJson());

      return true;
    } catch (error) {
      throw LocalFailure();
    }
  }

  @override
  Future<List<PokemonModel>> getCapturedPokemonList() async {
    try {
      Box<dynamic> box = await Hive.openBox('pokemon');
      return box.values.map((pokemonData) => PokemonModel.fromJson(pokemonData)).toList();
    } catch (error) {
      throw LocalFailure();
    }
  }
}
