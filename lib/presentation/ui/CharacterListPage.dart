import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/CharacterRiverpod.dart';

class CharacterListPage extends ConsumerWidget {
  const CharacterListPage({super.key});


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final charactersAsync = ref.watch(charactersProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Rick & Morty Charaters'),
        backgroundColor: Colors.green,
      ),
      body: charactersAsync.when(
        data: (characters) {
          return ListView.builder(
            itemCount: characters.length,
            itemBuilder: (context, index) {
              final character = characters[index];
              return ListTile(
                leading: character.image != null
                    ? Image.network(character.image!, width: 50)
                    : Icon(Icons.person),
                title: Text(character.name),
                subtitle: Text(character.species ?? 'Unknown Species'),
              );
            },
          );
        },
        loading: () {
          return Center(
            child: CircularProgressIndicator(),
          );
        },
        error: (error, stackTrace) {
          return Center(
            child: Text('Error: ${error.toString()}'),
          );
        },
      ),
    );
  }
}