class Student {
  final String name;
  final int age;
  bool isPresent;

  Student({
    required this.name,
    required this.age,
    this.isPresent = false,
  });

  // Toggle attendance status
  void toggleAttendance() {
    isPresent = !isPresent;
  }

  // Create a copy with updated attendance
  Student copyWith({bool? isPresent}) {
    return Student(
      name: name,
      age: age,
      isPresent: isPresent ?? this.isPresent,
    );
  }

  // Convert to Map for storage
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'age': age,
      'isPresent': isPresent,
    };
  }

  // Create from Map
  factory Student.fromMap(Map<String, dynamic> map) {
    return Student(
      name: map['name'],
      age: map['age'],
      isPresent: map['isPresent'] ?? false,
    );
  }
}