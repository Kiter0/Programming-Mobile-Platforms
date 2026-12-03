import 'package:flutter/foundation.dart';

class Student {
  final String id;
  final String name;
  final Map<String, List<double>> courseGrades;

  const Student({
    required this.id,
    required this.name,
    this.courseGrades = const {},
  });

  double get averageGrade {
    final allGrades = courseGrades.values.expand((grades) => grades).toList();
    if (allGrades.isEmpty) return 0.0;
    final sum = allGrades.reduce((a, b) => a + b);
    return sum / allGrades.length;
  }

  factory Student.fromJson(Map<String, dynamic> json) {
    final rawGrades = json['courseGrades'] as Map<String, dynamic>? ?? {};
    final parsedGrades = rawGrades.map(
      (courseId, grades) => MapEntry(
        courseId,
        (grades as List<dynamic>).map((g) => (g as num).toDouble()).toList(),
      ),
    );

    return Student(
      id: json['id'] as String,
      name: json['name'] as String,
      courseGrades: parsedGrades,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'courseGrades': courseGrades,
      'averageGrade': averageGrade,
    };
  }

  Student copyWith({
    String? id,
    String? name,
    Map<String, List<double>>? courseGrades,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      courseGrades: courseGrades ??
          this.courseGrades.map((k, v) => MapEntry(k, List<double>.from(v))),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! Student || other.id != id || other.name != name) return false;
    if (other.courseGrades.length != courseGrades.length) return false;

    for (final entry in courseGrades.entries) {
      if (!other.courseGrades.containsKey(entry.key)) return false;
      if (!listEquals(other.courseGrades[entry.key], entry.value)) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(
        id,
        name,
        Object.hashAll(
          courseGrades.entries.map((e) => Object.hash(e.key, Object.hashAll(e.value))),
        ),
      );
}