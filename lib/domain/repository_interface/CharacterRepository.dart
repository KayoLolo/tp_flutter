import '../models/character.dart';

abstract class CharacterRepository {
  Future<List<Character>> getCharacters();
}