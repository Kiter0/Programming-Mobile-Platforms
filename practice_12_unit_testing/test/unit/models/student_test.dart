import 'package:flutter_test/flutter_test.dart';
import 'package:practice_12_unit_testing/models/student.dart';

void main() {
  group('Student Model Tests', () {
    test('fromJson коректно десеріалізує обʼєкт Student', () {
      // Arrange
      final json = {
        'id': 'st_1',
        'name': 'Олексій Руденко',
        'courseGrades': {
          'mobile_dev': [95, 90.5],
          'databases': [88],
        },
      };

      // Act
      final student = Student.fromJson(json);

      // Assert
      expect(student.id, 'st_1');
      expect(student.name, 'Олексій Руденко');
      expect(student.courseGrades['mobile_dev'], [95.0, 90.5]);
      expect(student.courseGrades['databases'], [88.0]);
    });

    test('toJson коректно серіалізує обʼєкт Student у Map', () {
      // Arrange
      const student = Student(
        id: 'st_2',
        name: 'Іван Коваленко',
        courseGrades: {
          'algorithms': [80.0, 100.0],
        },
      );

      // Act
      final json = student.toJson();

      // Assert
      expect(json['id'], 'st_2');
      expect(json['name'], 'Іван Коваленко');
      expect(json['courseGrades'], {
        'algorithms': [80.0, 100.0],
      });
      expect(json['averageGrade'], 90.0);
    });

    test('copyWith створює нову копію зі зміненими полями без мутації оригіналу', () {
      // Arrange
      const original = Student(
        id: 'st_1',
        name: 'Старе Імʼя',
        courseGrades: {
          'math': [75.0],
        },
      );

      // Act
      final updated = original.copyWith(name: 'Нове Імʼя');

      // Assert
      expect(updated.id, original.id);
      expect(updated.name, 'Нове Імʼя');
      expect(updated.courseGrades, original.courseGrades);
      expect(original.name, 'Старе Імʼя');
    });

    test('equality (== та hashCode) порівнює студентів за значеннями полів', () {
      // Arrange
      const student1 = Student(
        id: 'st_1',
        name: 'Марія',
        courseGrades: {
          'oop': [90.0, 85.0],
        },
      );
      const student2 = Student(
        id: 'st_1',
        name: 'Марія',
        courseGrades: {
          'oop': [90.0, 85.0],
        },
      );
      const student3 = Student(
        id: 'st_2',
        name: 'Марія',
        courseGrades: {
          'oop': [90.0, 85.0],
        },
      );

      // Act & Assert
      expect(student1, equals(student2));
      expect(student1.hashCode, equals(student2.hashCode));
      expect(student1, isNot(equals(student3)));
    });

    test('averageGrade коректно обчислює середній бал по всіх курсах', () {
      // Arrange
      const student = Student(
        id: 'st_1',
        name: 'Анна',
        courseGrades: {
          'course1': [100.0, 80.0],
          'course2': [90.0],
        },
      );

      // Act
      final average = student.averageGrade;

      // Assert
      expect(average, 90.0);
    });

    test('averageGrade повертає 0.0, якщо у студента немає оцінок', () {
      // Arrange
      const student = Student(id: 'st_empty', name: 'Новачок');

      // Act
      final average = student.averageGrade;

      // Assert
      expect(average, 0.0);
    });
  });
}