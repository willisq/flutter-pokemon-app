import 'package:pokemon_app/features/pokemon/data/models/pokemon_model.dart';
import 'package:dio/dio.dart';
abstract class PokemonRemoteDataSource {
  Future<PokemonModel> getPokemon(int id);
}

class PokemonRemoteDataSourceImpl extends PokemonRemoteDataSource{

  final Dio _dio = Dio();

  @override
  Future<PokemonModel> getPokemon(int id) async{
    final response = await _dio.get('https://pokeapi.co/api/v2/pokemon/$id');

    return PokemonModel.fromJson(response.data);
  }
}