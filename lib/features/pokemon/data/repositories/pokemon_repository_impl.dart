import 'package:dio/dio.dart';
import 'package:pokemon_app/core/either.dart';
import 'package:pokemon_app/core/failures.dart';
import 'package:pokemon_app/features/pokemon/data/datasources/pokemon_local_datasource.dart';
import 'package:pokemon_app/features/pokemon/data/datasources/pokemon_remote_data_source.dart';
import 'package:pokemon_app/features/pokemon/domain/entities/pokemon.dart';
import 'package:pokemon_app/features/pokemon/domain/repositories/pokemon_repository.dart';

class PokemonRepositoryImpl implements PokemonRepository {
  final PokemonLocalDataSource pokemonLocalDataSource;
  final PokemonRemoteDataSource pokemonRemoteDataSource;

  PokemonRepositoryImpl({
    required this.pokemonLocalDataSource,
    required this.pokemonRemoteDataSource,
  });

  @override
  Future<Either<Failure, bool>> capturePokemon(Pokemon pokemon) async {
    try {
      final bool response = await pokemonLocalDataSource.capturePokemon(
        pokemon,
      );
      return Right(value: response);
    } on LocalFailure {
      return Left(value: LocalFailure());
    }
  }

  @override
  Future<Either<Failure, Pokemon>> getPokemon(int id) async {
    try {
      final Pokemon response = await pokemonRemoteDataSource.getPokemon(id);
      return Right(value: response);
    } on DioException {
      return Left(value: ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<Pokemon>>> getPokemonList() async {
    try {
      final List<Pokemon> response = await pokemonLocalDataSource
          .getCapturedPokemonList();
      return Right(value: response);
    } on LocalFailure {
      return Left(value: LocalFailure());
    }
  }
}
