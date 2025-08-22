class Usuario {
  final String id;
  final String username;
  final String rol;
  final String nombre;
  final String email;

  Usuario({
    required this.id,
    required this.username,
    required this.rol,
    required this.nombre,
    required this.email,
  });

  bool get esAdmin => rol == 'admin';
  bool get esCliente => rol == 'cliente';

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['_id'] ?? '',
      username: json['username'] ?? '',
      rol: json['rol'] ?? 'cliente',
      nombre: json['nombre'] ?? '',
      email: json['email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'username': username,
      'rol': rol,
      'nombre': nombre,
      'email': email,
    };
  }

  @override
  String toString() {
    return 'Usuario{id: $id, username: $username, rol: $rol}';
  }
}
