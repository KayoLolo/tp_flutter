import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/api/CharacterApi.dart';
import 'data/repository_implementation/CharacterRepositoryImpl.dart';
import 'presentation/controllers/CharacterController.dart';
import 'presentation/ui/CharacterListPage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    
    final api = CharacterApi();
    final repository = CharacterRepositoryImpl(api);
    final controller = CharacterController(repository);
    
    
    controller.loadCharacters();
    
    return ChangeNotifierProvider(
      create: (_) => controller,
      child: MaterialApp(
        title: 'Rick & Morty App',
        theme: ThemeData(
          primarySwatch: Colors.green,
          useMaterial3: true,
        ),
        home: CharacterListPage(),
      ),
    );
  }
}