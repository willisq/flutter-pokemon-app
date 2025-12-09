import 'package:pokemon_app/core/either.dart';
import 'package:pokemon_app/core/failures.dart';
import 'package:pokemon_app/features/pokemon/domain/entities/pokemon.dart';
import 'package:pokemon_app/features/pokemon/domain/repositories/pokemon_repository.dart';

class GetCapturedPokemonUseCase {
 final PokemonRepository repository;

  GetCapturedPokemonUseCase({required this.repository});

  Future<Either<Failure, List<Pokemon>>> call(){
    return repository.getPokemonList();
  }
}