import 'package:flutter_test/flutter_test.dart';
import 'package:practice_12_unit_testing/utils/grade_calculator.dart';

void main() {
  late GradeCalculator calculator;

  setUp(() {
    calculator = GradeCalculator();
  });

  group('GradeCalculator - calculateAverage', () {
    test('обчислює середнє арифметичне для списку оцінок', () {
      // Arrange
      final grades = [80.0, 90.0, 100.0];

      // Act
      final result = calculator.calculateAverage(grades);

      // Assert
      expect(result, 90.0);
    });

    test('повертає 0.0 для порожнього списку оцінок', () {
      // Arrange
      final grades = <double>[];

      // Act
      final result = calculator.calculateAverage(grades);

      // Assert
      expect(result, 0.0);
    });

    test('викидає ArgumentError, якщо оцінка більша за 100 або менша за 0', () {
      // Arrange
      final overMaxGrades = [85.0, 105.0];
      final negativeGrades = [-1.0, 70.0];

      // Act & Assert
      expect(() => calculator.calculateAverage(overMaxGrades), throwsArgumentError);
      expect(() => calculator.calculateAverage(negativeGrades), throwsArgumentError);
    });
  });

  group('GradeCalculator - calculateGPA', () {
    test('конвертує 90 балів у GPA 4.0', () {
      // Arrange
      final grades = [90.0];

      // Act
      final gpa = calculator.calculateGPA(grades);

      // Assert
      expect(gpa, 4.0);
    });

    test('конвертує 75 балів у GPA 3.0', () {
      // Arrange
      final grades = [75.0];

      // Act
      final gpa = calculator.calculateGPA(grades);

      // Assert
      expect(gpa, 3.0);
    });

    test('конвертує 60 балів у GPA 2.0', () {
      // Arrange
      final grades = [60.0];

      // Act
      final gpa = calculator.calculateGPA(grades);

      // Assert
      expect(gpa, 2.0);
    });

    test('повертає 0.0 для порожнього списку та коли всі оцінки дорівнюють 0', () {
      // Arrange
      final emptyList = <double>[];
      final zeroGrades = [0.0, 0.0, 0.0];

      // Act
      final emptyGpa = calculator.calculateGPA(emptyList);
      final zeroGpa = calculator.calculateGPA(zeroGrades);

      // Assert
      expect(emptyGpa, 0.0);
      expect(zeroGpa, 0.0);
    });

    test('викидає ArgumentError для оцінок > 100 у calculateGPA', () {
      // Arrange
      final invalidGrades = [95.0, 101.0];

      // Act & Assert
      expect(() => calculator.calculateGPA(invalidGrades), throwsArgumentError);
    });
  });

  group('GradeCalculator - getLetterGrade та isPassingGrade', () {
    test('повертає коректні літерні оцінки A, B, C, D, F', () {
      // Arrange & Act & Assert
      expect(calculator.getLetterGrade(95), 'A');
      expect(calculator.getLetterGrade(85), 'B');
      expect(calculator.getLetterGrade(75), 'C');
      expect(calculator.getLetterGrade(65), 'D');
      expect(calculator.getLetterGrade(59), 'F');
    });

    test('isPassingGrade перевіряє поріг проходження >= 60%', () {
      // Arrange
      const passingBoundary = 60.0;
      const failingBoundary = 59.9;

      // Act
      final isPassed = calculator.isPassingGrade(passingBoundary);
      final isFailed = calculator.isPassingGrade(failingBoundary);

      // Assert
      expect(isPassed, isTrue);
      expect(isFailed, isFalse);
    });
  });
}