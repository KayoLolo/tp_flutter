import '../../domain/models/character.dart';
import '../../domain/repository_interface/CharacterRepository.dart';
import '../api/CharacterApi.dart';

class CharacterRepositoryImpl implements CharacterRepository{
  final CharacterApi api;

  CharacterRepositoryImpl(this.api);


  @override
  Future<List<Character>> getCharacters() async{
    return api.getCharacters();
  }

}