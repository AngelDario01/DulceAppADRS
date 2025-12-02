class Registro {
  int? id;
  String? nombre;
  String? apellidos;
  String? fechaNacimiento;
  String? telefono;
  String? correo;

  Registro({
    this.id,
    this.nombre,
    this.apellidos,
    this.fechaNacimiento,
    this.telefono,
    this.correo,
  });
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'apellidos': apellidos,
      'fechaNacimiento': fechaNacimiento,
      'telefono': telefono,
      'correo': correo,
    };
  }

  factory Registro.fromMap(Map<String, dynamic> map) {
    return Registro(
      id: map['id'],
      nombre: map['nombre'],
      apellidos: map['apellidos'],
      fechaNacimiento: map['fechaNacimiento'],
      telefono: map['telefono'],
      correo: map['correo'],
    );
  }
}
