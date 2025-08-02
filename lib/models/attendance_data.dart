import 'student.dart';

class AttendanceData {
  final String roomName;
  final DateTime date;
  final List<Student> students;

  AttendanceData({
    required this.roomName,
    required this.date,
    required this.students,
  });

  // Get present count
  int get presentCount => students.where((student) => student.isPresent).length;

  // Get absent count
  int get absentCount => students.length - presentCount;

  // Get attendance percentage
  double get attendancePercentage => 
      students.isEmpty ? 0.0 : (presentCount / students.length) * 100;

  // Toggle specific student attendance
  void toggleStudentAttendance(int index) {
    if (index >= 0 && index < students.length) {
      students[index].toggleAttendance();
    }
  }

  // Mark all present
  void markAllPresent() {
    for (var student in students) {
      student.isPresent = true;
    }
  }

  // Mark all absent
  void markAllAbsent() {
    for (var student in students) {
      student.isPresent = false;
    }
  }

  // Convert to Map for storage
  Map<String, dynamic> toMap() {
    return {
      'roomName': roomName,
      'date': date.toIso8601String(),
      'students': students.map((student) => student.toMap()).toList(),
    };
  }

  // Create from Map
  factory AttendanceData.fromMap(Map<String, dynamic> map) {
    return AttendanceData(
      roomName: map['roomName'],
      date: DateTime.parse(map['date']),
      students: (map['students'] as List)
          .map((studentMap) => Student.fromMap(studentMap))
          .toList(),
    );
  }

  // Create default data for Boys Room 101
  factory AttendanceData.defaultBoysRoom101() {
    return AttendanceData(
      roomName: "Boys Room 101",
      date: DateTime.now(),
      students: [
        Student(name: "Alex Johnson", age: 8),
        Student(name: "Ben Miller", age: 9),
        Student(name: "Charlie Davis", age: 7),
        Student(name: "David Wilson", age: 10),
        Student(name: "Ethan Brown", age: 8),
        Student(name: "Felix Garcia", age: 9),
        Student(name: "George Taylor", age: 7),
        Student(name: "Henry Anderson", age: 10),
        Student(name: "Ian Thomas", age: 8),
        Student(name: "Jack Martinez", age: 9),
      ],
    );
  }
}