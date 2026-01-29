import 'package:flutter/material.dart';
import '../../domain/models/character.dart';
import '../../data/repository_implementation/CharacterRepositoryImpl.dart';

class CharacterController extends ChangeNotifier{

  final CharacterRepositoryImpl repository;

  List<Character> characters = [];
  bool isLoading = false;
  String? errorMessage;

  CharacterController(this.repository);

  Future<void> loadCharacters() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

      try {
        characters = await repository.getCharacters();
      }catch(e){
        errorMessage = 'Error: ${e.toString()}';
      }
      finally{
        isLoading =false;
        notifyListeners();
      }
    
    

  }

}