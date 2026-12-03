import '../models/student.dart';

abstract class StudentRepository {
  Future<Student?> getStudentById(String id);
  Future<List<Student>> getAllStudents();
  Future<void> saveStudent(Student student);
}