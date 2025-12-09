import 'package:get_it/get_it.dart';
import 'package:pokemon_app/features/pokemon/data/datasources/pokemon_local_datasource.dart';
import 'package:pokemon_app/features/pokemon/data/datasources/pokemon_remote_data_source.dart';
import 'package:pokemon_app/features/pokemon/data/repositories/pokemon_repository_impl.dart';
import 'package:pokemon_app/features/pokemon/domain/repositories/pokemon_repository.dart';
import 'package:pokemon_app/features/pokemon/domain/use_cases/capture_pokemon.dart';
import 'package:pokemon_app/features/pokemon/domain/use_cases/get_captured_pokemon.dart';
import 'package:pokemon_app/features/pokemon/domain/use_cases/search_pokemon.dart';
import 'package:pokemon_app/features/pokemon/presentation/bloc/search_pokemon_bloc.dart';

final GetIt sl = GetIt.instance;

Future<void> init() async {
  // Bloc
  sl.registerFactory(
    () => SearchPokemonBloc(
      sl(),
      sl(),
      sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => CapturePokemonUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetCapturedPokemonUseCase(repository: sl()));
  sl.registerLazySingleton(() => SearchPokemonUseCase(repository: sl()));

  // Repository
  sl.registerLazySingleton<PokemonRepository>(
    () => PokemonRepositoryImpl(
      pokemonLocalDataSource: sl(),
      pokemonRemoteDataSource: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<PokemonLocalDataSource>(
    () => HivePokemonLocalDataSourceImpl(),
  );

  sl.registerLazySingleton<PokemonRemoteDataSource>(
    () => PokemonRemoteDataSourceImpl(),
  );
}