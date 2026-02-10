import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/api/CharacterApi.dart';
import '../../data/repository_implementation/CharacterRepositoryImpl.dart';
import '../../domain/models/character.dart';


final characterApiProvider = Provider((ref) {
  return CharacterApi();
});


final characterRepositoryProvider = Provider((ref) {
  final api = ref.watch(characterApiProvider);
  return CharacterRepositoryImpl(api);
});


final charactersProvider = FutureProvider<List<Character>>((ref) async {
  final repository = ref.watch(characterRepositoryProvider);
  return await repository.getCharacters();
});
