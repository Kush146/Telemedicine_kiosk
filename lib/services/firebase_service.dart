import 'package:firebase_database/firebase_database.dart';
import '../models/doctor.dart';
import '../models/appointment.dart';

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();
  factory FirebaseService() => _instance;
  FirebaseService._internal();

  // Mock data for demo purposes
  List<Doctor> _mockDoctors = [];
  List<Appointment> _mockAppointments = [];

  // Doctor status management
  Stream<List<Doctor>> getDoctorStatusStream() {
    return Stream.periodic(const Duration(seconds: 2), (_) {
      return _mockDoctors;
    });
  }

  Future<void> updateDoctorStatus(String doctorId, bool isAvailable, String status) async {
    // Mock implementation
    final index = _mockDoctors.indexWhere((d) => d.id == doctorId);
    if (index != -1) {
      _mockDoctors[index] = _mockDoctors[index].copyWith(
        isAvailable: isAvailable,
        status: status,
        lastSeen: DateTime.now(),
      );
    }
  }

  // Appointment management
  Future<String> createAppointment(Appointment appointment) async {
    // Mock implementation
    final newAppointment = appointment.copyWith(id: DateTime.now().millisecondsSinceEpoch.toString());
    _mockAppointments.add(newAppointment);
    
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    return newAppointment.id;
  }

  Stream<List<Appointment>> getAppointmentsStream() {
    return Stream.value(_mockAppointments);
  }

  // Initialize mock data
  Future<void> initializeMockData() async {
    _mockDoctors = [
      Doctor(
        id: 'doctor1',
        name: 'Dr. Sarah Johnson',
        specialization: 'General Medicine',
        isAvailable: true,
        status: 'online',
        lastSeen: DateTime.now(),
      ),
      Doctor(
        id: 'doctor2',
        name: 'Dr. Michael Chen',
        specialization: 'Cardiology',
        isAvailable: false,
        status: 'busy',
        lastSeen: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
      Doctor(
        id: 'doctor3',
        name: 'Dr. Emily Rodriguez',
        specialization: 'Pediatrics',
        isAvailable: true,
        status: 'online',
        lastSeen: DateTime.now(),
      ),
    ];
  }
}
