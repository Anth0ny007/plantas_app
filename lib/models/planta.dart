class Planta {

  int? id;
  String nombre;

  Planta({
    this.id,
    required this.nombre,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
    };
  }

  factory Planta.fromMap(Map<String, dynamic> map) {
    return Planta(
      id: map['id'],
      nombre: map['nombre'],
    );
  }
}