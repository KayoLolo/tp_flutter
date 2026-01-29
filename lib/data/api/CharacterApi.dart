import 'dart:convert';
import '../../domain/models/character.dart';
import 'package:http/http.dart' as http;


class CharacterApi {
  
  
  Future<List<Character>> getCharacters() async {
    final response = await http.get(
      Uri.parse('https://rickandmortyapi.com/api/character'),
    );

    if(response.statusCode == 200){
      final Map<String, dynamic> data = json.decode(response.body);
      final List results = data['results'] ;
      return results.map((json) => Character.fromJson(json)).toList();
    }else{
      throw Exception('Failed to load data');
    }

  }
  
}