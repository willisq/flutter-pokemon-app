import 'package:pokemon_app/core/either.dart';
import 'package:pokemon_app/core/failures.dart';
import 'package:pokemon_app/features/pokemon/domain/entities/pokemon.dart';

abstract class PokemonRepository {
  Future<Either<Failure, Pokemon>> getPokemon(int id);
  Future<Either<Failure, bool>> capturePokemon(Pokemon pokemon);
  Future<Either<Failure, List<Pokemon>>> getPokemonList();
}
