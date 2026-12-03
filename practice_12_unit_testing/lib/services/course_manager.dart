import '../models/student.dart';
import '../utils/grade_calculator.dart';
import 'student_repository.dart';

typedef StudentReport = Map<String, dynamic>;

class CourseManager {
  final StudentRepository _repository;
  final GradeCalculator _calculator;

  CourseManager(this._repository, {GradeCalculator? calculator})
      : _calculator = calculator ?? GradeCalculator();

  Future<void> addGrade(String studentId, String courseId, double grade) async {
    if (grade < 0 || grade > 100) {
      throw ArgumentError.value(grade, 'grade', 'Grade must be 0..100');
    }

    final student = await _repository.getStudentById(studentId);
    if (student == null) {
      throw StateError('Student not found');
    }

    final updatedGrades = student.courseGrades.map(
      (key, value) => MapEntry(key, List<double>.from(value)),
    );
    updatedGrades.putIfAbsent(courseId, () => []).add(grade);

    final updatedStudent = student.copyWith(courseGrades: updatedGrades);
    await _repository.saveStudent(updatedStudent);
  }

  Future<StudentReport> getStudentReport(String studentId) async {
    final student = await _repository.getStudentById(studentId);
    if (student == null) {
      throw StateError('Student not found');
    }

    final allGrades =
        student.courseGrades.values.expand((grades) => grades).toList();
    final avg = _calculator.calculateAverage(allGrades);
    final gpa = _calculator.calculateGPA(allGrades);

    return {
      'studentId': student.id,
      'name': student.name,
      'courseGrades': student.courseGrades,
      'averageGrade': avg,
      'gpa': gpa,
      'letterGrade': _calculator.getLetterGrade(avg),
      'isPassing': _calculator.isPassingGrade(avg),
    };
  }

  Future<List<Student>> getTopStudents(int n) async {
    if (n <= 0) {
      throw ArgumentError.value(n, 'n', 'Count must be > 0');
    }

    final students = await _repository.getAllStudents();
    final sorted = List<Student>.from(students)
      ..sort((a, b) => b.averageGrade.compareTo(a.averageGrade));

    return sorted.take(n).toList();
  }
}