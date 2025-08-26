import 'package:flutter/foundation.dart';
import '../models/attendance.dart';
import '../services/database_service.dart';

class AttendanceProvider with ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService();
  List<Attendance> _attendanceRecords = [];
  bool _isLoading = false;
  String? _error;

  List<Attendance> get attendanceRecords => _attendanceRecords;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadAttendanceByStudent(int studentId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _attendanceRecords = await _databaseService.getAttendanceByStudent(studentId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadAttendanceByDate(DateTime date) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _attendanceRecords = await _databaseService.getAttendanceByDate(date);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addAttendance(Attendance attendance) async {
    try {
      final id = await _databaseService.insertAttendance(attendance);
      final newAttendance = attendance.copyWith(id: id);
      _attendanceRecords.add(newAttendance);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  Future<void> updateAttendance(Attendance attendance) async {
    try {
      await _databaseService.updateAttendance(attendance);
      final index = _attendanceRecords.indexWhere((a) => a.id == attendance.id);
      if (index != -1) {
        _attendanceRecords[index] = attendance;
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
