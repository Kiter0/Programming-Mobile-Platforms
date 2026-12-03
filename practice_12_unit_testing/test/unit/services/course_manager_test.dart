import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:practice_12_unit_testing/models/student.dart';
import 'package:practice_12_unit_testing/services/course_manager.dart';
import 'package:practice_12_unit_testing/services/student_repository.dart';

class MockStudentRepository extends Mock implements StudentRepository {}

void main() {
  late MockStudentRepository mockRepository;
  late CourseManager courseManager;

  setUpAll(() {
    registerFallbackValue(const Student(id: 'fallback', name: 'Fallback'));
  });

  setUp(() {
    mockRepository = MockStudentRepository();
    courseManager = CourseManager(mockRepository);
  });

  group('CourseManager - addGrade', () {
    test('додає оцінку студенту та зберігає оновлений запис у репозиторій', () async {
      // Arrange
      const student = Student(
        id: 'st_1',
        name: 'Олексій',
        courseGrades: {'flutter': [90.0]},
      );
      when(() => mockRepository.getStudentById('st_1'))
          .thenAnswer((_) async => student);
      when(() => mockRepository.saveStudent(any())).thenAnswer((_) async {});

      // Act
      await courseManager.addGrade('st_1', 'flutter', 100.0);

      // Assert
      final captured = verify(() => mockRepository.saveStudent(captureAny()))
          .captured
          .single as Student;
      expect(captured.courseGrades['flutter'], [90.0, 100.0]);
      verify(() => mockRepository.getStudentById('st_1')).called(1);
    });

    test('викидає StateError, якщо студента не знайдено', () async {
      // Arrange
      when(() => mockRepository.getStudentById('unknown'))
          .thenAnswer((_) async => null);

      // Act & Assert
      expect(
        () => courseManager.addGrade('unknown', 'flutter', 85.0),
        throwsStateError,
      );
      verifyNever(() => mockRepository.saveStudent(any()));
    });

    test('викидає ArgumentError, якщо оцінка виходить за межі 0..100', () async {
      // Arrange
      const invalidGrade = 110.0;

      // Act & Assert
      expect(
        () => courseManager.addGrade('st_1', 'flutter', invalidGrade),
        throwsArgumentError,
      );
      verifyZeroInteractions(mockRepository);
    });
  });

  group('CourseManager - getStudentReport', () {
    test('формує повний звіт успішності студента', () async {
      // Arrange
      const student = Student(
        id: 'st_1',
        name: 'Дмитро',
        courseGrades: {
          'math': [90.0],
          'cs': [90.0],
        },
      );
      when(() => mockRepository.getStudentById('st_1'))
          .thenAnswer((_) async => student);

      // Act
      final report = await courseManager.getStudentReport('st_1');

      // Assert
      expect(report['studentId'], 'st_1');
      expect(report['name'], 'Дмитро');
      expect(report['averageGrade'], 90.0);
      expect(report['gpa'], 4.0);
      expect(report['letterGrade'], 'A');
      expect(report['isPassing'], isTrue);
    });

    test('викидає StateError при запиті звіту для неіснуючого студента', () async {
      // Arrange
      when(() => mockRepository.getStudentById('missing'))
          .thenAnswer((_) async => null);

      // Act & Assert
      expect(
        () => courseManager.getStudentReport('missing'),
        throwsStateError,
      );
    });
  });

  group('CourseManager - getTopStudents', () {
    test('повертає топ-N студентів, відсортованих за середнім балом за спаданням', () async {
      // Arrange
      const s1 = Student(id: '1', name: 'Студент А', courseGrades: {'c1': [70.0]});
      const s2 = Student(id: '2', name: 'Студент Б', courseGrades: {'c1': [98.0]});
      const s3 = Student(id: '3', name: 'Студент В', courseGrades: {'c1': [85.0]});

      when(() => mockRepository.getAllStudents())
          .thenAnswer((_) async => [s1, s2, s3]);

      // Act
      final top2 = await courseManager.getTopStudents(2);

      // Assert
      expect(top2.length, 2);
      expect(top2[0].id, '2');
      expect(top2[1].id, '3');
    });

    test('викидає ArgumentError, якщо n <= 0', () async {
      // Arrange & Act & Assert
      expect(() => courseManager.getTopStudents(0), throwsArgumentError);
      verifyZeroInteractions(mockRepository);
    });
  });
}