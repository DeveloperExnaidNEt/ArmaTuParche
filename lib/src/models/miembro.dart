class TeamMember {
  // 1. Cambiamos int a String para evitar conflictos de tipos con la base de datos
  String id;
  String name;
  String email;

  TeamMember({
    required this.id,
    required this.name,
    required this.email,
  });

  factory TeamMember.fromJson(Map<String, dynamic> json) {
    return TeamMember(
      // 2. Usamos .toString() para asegurar que no falle si viene como número
      id: json['id']?.toString() ?? '0',
      name: json['name'] ?? 'Sin nombre',
      email: json['email'] ?? 'Sin email',
    );
  }
}