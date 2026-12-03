class GradeCalculator {
  void _validateScore(double score) {
    if (score < 0 || score > 100) {
      throw ArgumentError.value(
        score,
        'score',
        'Оцінка повинна бути в межах від 0 до 100',
      );
    }
  }

  double calculateAverage(List<double> grades) {
    if (grades.isEmpty) return 0.0;
    for (final grade in grades) {
      _validateScore(grade);
    }
    final sum = grades.reduce((a, b) => a + b);
    return sum / grades.length;
  }

  double calculateGPA(List<double> grades) {
    if (grades.isEmpty) return 0.0;

    double totalPoints = 0.0;
    for (final grade in grades) {
      _validateScore(grade);
      if (grade >= 90) {
        totalPoints += 4.0;
      } else if (grade >= 75) {
        totalPoints += 3.0;
      } else if (grade >= 60) {
        totalPoints += 2.0;
      } else {
        totalPoints += 0.0;
      }
    }
    return totalPoints / grades.length;
  }

  String getLetterGrade(double score) {
    _validateScore(score);
    if (score >= 90) return 'A';
    if (score >= 80) return 'B';
    if (score >= 70) return 'C';
    if (score >= 60) return 'D';
    return 'F';
  }

  bool isPassingGrade(double score) {
    _validateScore(score);
    return score >= 60;
  }
}