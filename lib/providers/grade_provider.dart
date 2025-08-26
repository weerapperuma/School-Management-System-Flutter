import 'package:flutter/foundation.dart';
import '../models/grade.dart';
import '../services/database_service.dart';

class GradeProvider with ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService();
  List<Grade> _grades = [];
  bool _isLoading = false;
  String? _error;

  List<Grade> get grades => _grades;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadGradesByStudent(int studentId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _grades = await _databaseService.getGradesByStudent(studentId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadGradesByStudentAndTerm(int studentId, String term) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _grades = await _databaseService.getGradesByStudentAndTerm(
        studentId,
        term,
      );
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addGrade(Grade grade) async {
    try {
      final id = await _databaseService.insertGrade(grade);
      final newGrade = grade.copyWith(id: id);
      _grades.add(newGrade);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  Future<void> updateGrade(Grade grade) async {
    try {
      await _databaseService.updateGrade(grade);
      final index = _grades.indexWhere((g) => g.id == grade.id);
      if (index != -1) {
        _grades[index] = grade;
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  Future<void> deleteGrade(int id) async {
    try {
      await _databaseService.deleteGrade(id);
      _grades.removeWhere((grade) => grade.id == id);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  double calculateGPA() {
    if (_grades.isEmpty) return 0.0;

    double totalPoints = 0.0;
    int totalSubjects = _grades.length;

    for (var grade in _grades) {
      switch (grade.grade.toUpperCase()) {
        case 'A':
          totalPoints += 4.0;
          break;
        case 'B':
          totalPoints += 3.0;
          break;
        case 'C':
          totalPoints += 2.0;
          break;
        case 'D':
          totalPoints += 1.0;
          break;
        case 'F':
          totalPoints += 0.0;
          break;
      }
    }

    return totalPoints / totalSubjects;
  }

  Map<String, double> getSubjectAverages() {
    Map<String, List<double>> subjectScores = {};

    for (var grade in _grades) {
      if (!subjectScores.containsKey(grade.subject)) {
        subjectScores[grade.subject] = [];
      }
      subjectScores[grade.subject]!.add(grade.score);
    }

    Map<String, double> averages = {};
    subjectScores.forEach((subject, scores) {
      double average = scores.reduce((a, b) => a + b) / scores.length;
      averages[subject] = average;
    });

    return averages;
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
