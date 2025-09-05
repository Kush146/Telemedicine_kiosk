class Appointment {
  final String id;
  final String patientName;
  final String patientPhone;
  final String doctorId;
  final DateTime scheduledTime;
  final String status;
  final String notes;

  Appointment({
    required this.id,
    required this.patientName,
    required this.patientPhone,
    required this.doctorId,
    required this.scheduledTime,
    required this.status,
    required this.notes,
  });

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      id: json['id'] ?? '',
      patientName: json['patientName'] ?? '',
      patientPhone: json['patientPhone'] ?? '',
      doctorId: json['doctorId'] ?? '',
      scheduledTime: DateTime.parse(json['scheduledTime'] ?? DateTime.now().toIso8601String()),
      status: json['status'] ?? 'pending',
      notes: json['notes'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patientName': patientName,
      'patientPhone': patientPhone,
      'doctorId': doctorId,
      'scheduledTime': scheduledTime.toIso8601String(),
      'status': status,
      'notes': notes,
    };
  }

  Appointment copyWith({
    String? id,
    String? patientName,
    String? patientPhone,
    String? doctorId,
    DateTime? scheduledTime,
    String? status,
    String? notes,
  }) {
    return Appointment(
      id: id ?? this.id,
      patientName: patientName ?? this.patientName,
      patientPhone: patientPhone ?? this.patientPhone,
      doctorId: doctorId ?? this.doctorId,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      status: status ?? this.status,
      notes: notes ?? this.notes,
    );
  }
}
