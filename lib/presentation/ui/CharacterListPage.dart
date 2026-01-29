import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/CharacterController.dart';

class CharacterListPage extends StatelessWidget{

  @override
  Widget build(BuildContext context){
    final controller = Provider.of<CharacterController>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Rick & Morty Charaters'),
        backgroundColor: Colors.green),
        body: _buildBody(controller),
    );
  }

Widget _buildBody(CharacterController controller){
  if(controller.isLoading){
    return Center(
      child: CircularProgressIndicator(),
    );
  }
  
  if(controller.errorMessage != null){
    return Center(
      child: Text(controller.errorMessage!),
    );
  }

  return ListView.builder(
    itemCount: controller.characters.length,
    itemBuilder: (context, index){
      final character = controller.characters[index];
      return ListTile(
        leading: character.image != null
        ? Image.network(character.image!, width: 50): Icon( Icons.person),
        title: Text(character.name),
        subtitle: Text(character.species ?? 'Unknown Species'),
      );
    },
  );
}

}