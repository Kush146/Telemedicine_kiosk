class Doctor {
  final String id;
  final String name;
  final String specialization;
  final bool isAvailable;
  final DateTime lastSeen;
  final String status;

  Doctor({
    required this.id,
    required this.name,
    required this.specialization,
    required this.isAvailable,
    required this.lastSeen,
    required this.status,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      specialization: json['specialization'] ?? '',
      isAvailable: json['isAvailable'] ?? false,
      lastSeen: DateTime.parse(json['lastSeen'] ?? DateTime.now().toIso8601String()),
      status: json['status'] ?? 'offline',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'specialization': specialization,
      'isAvailable': isAvailable,
      'lastSeen': lastSeen.toIso8601String(),
      'status': status,
    };
  }

  Doctor copyWith({
    String? id,
    String? name,
    String? specialization,
    bool? isAvailable,
    DateTime? lastSeen,
    String? status,
  }) {
    return Doctor(
      id: id ?? this.id,
      name: name ?? this.name,
      specialization: specialization ?? this.specialization,
      isAvailable: isAvailable ?? this.isAvailable,
      lastSeen: lastSeen ?? this.lastSeen,
      status: status ?? this.status,
    );
  }
}
