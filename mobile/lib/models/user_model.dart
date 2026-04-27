class UserModel {
  final int id;
  final String nombre;
  final String correo;
  final String? telefono;
  final String rol;
  final String? avatarUrl;
  final bool verificado;
  final TecnicoPerfilModel? perfilTecnico;

  UserModel({
    required this.id,
    required this.nombre,
    required this.correo,
    this.telefono,
    required this.rol,
    this.avatarUrl,
    required this.verificado,
    this.perfilTecnico,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'],
    nombre: json['nombre'],
    correo: json['correo'],
    telefono: json['telefono'],
    rol: json['rol'],
    avatarUrl: json['avatar_url'],
    verificado: json['verificado'] == 1 || json['verificado'] == true,
    perfilTecnico: json['perfil_tecnico'] != null
        ? TecnicoPerfilModel.fromJson(json['perfil_tecnico'])
        : null,
  );

  bool get esCliente => rol == 'cliente';
  bool get esTecnico => rol == 'tecnico';
}

class TecnicoPerfilModel {
  final int id;
  final String? especialidad;
  final int aniosExperiencia;
  final bool disponible;
  final double calificacionPromedio;
  final int totalResenas;
  final int totalServicios;
  final double? latitud;
  final double? longitud;
  final double precioPorHora;

  TecnicoPerfilModel({
    required this.id,
    this.especialidad,
    required this.aniosExperiencia,
    required this.disponible,
    required this.calificacionPromedio,
    required this.totalResenas,
    required this.totalServicios,
    this.latitud,
    this.longitud,
    required this.precioPorHora,
  });

  factory TecnicoPerfilModel.fromJson(Map<String, dynamic> json) => TecnicoPerfilModel(
    id: json['id'] ?? 0,
    especialidad: json['especialidad'],
    aniosExperiencia: json['anios_experiencia'] ?? 0,
    disponible: json['disponible'] == 1 || json['disponible'] == true,
    calificacionPromedio: double.tryParse(json['calificacion_promedio'].toString()) ?? 0.0,
    totalResenas: json['total_resenas'] ?? 0,
    totalServicios: json['total_servicios'] ?? 0,
    latitud: json['latitud'] != null ? double.tryParse(json['latitud'].toString()) : null,
    longitud: json['longitud'] != null ? double.tryParse(json['longitud'].toString()) : null,
    precioPorHora: double.tryParse(json['precio_por_hora'].toString()) ?? 50.0,
  );
}
