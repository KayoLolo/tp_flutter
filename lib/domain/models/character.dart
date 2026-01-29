class Character {
  final int id;
  final String name;
  final String? species;
  final String? origin;
  final String? location;
  final String? image;

  const Character({
    required this.id,
    required this.name,
    this.species,
     this.origin,
     this.location,
     this.image,
  });

  factory Character.fromJson(Map<String, dynamic> json){
    return Character(
      id: json['id'],
      name: json['name'],
      species: json['species'],
      origin: json['origin']?['name'],
      location: json['location']?['name'],
      image: json['imgae'],
    );
  }
}