import 'package:flutter/material.dart';
import '../models/student.dart';

class StudentAttendanceCard extends StatelessWidget {
  final Student student;
  final VoidCallback onToggle;
  final int index;

  const StudentAttendanceCard({
    super.key,
    required this.student,
    required this.onToggle,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: student.isPresent 
              ? Colors.green.withOpacity(0.3)
              : Colors.grey.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: student.isPresent
              ? LinearGradient(
                  colors: [
                    Colors.green.withOpacity(0.05),
                    Colors.green.withOpacity(0.02),
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                )
              : null,
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            leading: CircleAvatar(
              radius: 24,
              backgroundColor: student.isPresent 
                ? Colors.green.withOpacity(0.1)
                : Colors.grey.withOpacity(0.1),
              child: Text(
                '${index + 1}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: student.isPresent 
                    ? Colors.green.shade700
                    : Colors.grey.shade600,
                ),
              ),
            ),
            title: Text(
              student.name,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: student.isPresent 
                  ? Colors.green.shade700
                  : Colors.grey.shade800,
              ),
            ),
            subtitle: Row(
              children: [
                Icon(
                  Icons.cake,
                  size: 16,
                  color: Colors.grey.shade600,
                ),
                const SizedBox(width: 4),
                Text(
                  'Age: ${student.age} years',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: student.isPresent 
                      ? Colors.green.withOpacity(0.1)
                      : Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    student.isPresent ? 'Present' : 'Absent',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: student.isPresent 
                        ? Colors.green.shade700
                        : Colors.red.shade700,
                    ),
                  ),
                ),
              ],
            ),
            trailing: Transform.scale(
              scale: 1.3,
              child: Checkbox(
                value: student.isPresent,
                onChanged: (_) => onToggle(),
                activeColor: Colors.green,
                checkColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}