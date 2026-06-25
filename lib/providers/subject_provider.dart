import 'package:flutter/material.dart';
import '../models/subject.dart';

class SubjectProvider with ChangeNotifier {
  final List<Subject> _subjects = [];
  int _currentIndex = 0;
  double? _draftMark;

  List<Subject> get subjects => List.unmodifiable(_subjects);
  int get currentIndex => _currentIndex;
  double? get draftMark => _draftMark;

  void changeTab(int index) {
    _currentIndex = index;
    _draftMark = null;
    notifyListeners();
  }

  void setDraftMark(double? mark) {
    _draftMark = mark;
    notifyListeners();
  }

  String get draftGrade {
    final mark = _draftMark;
    if (mark == null || mark < 0 || mark > 100) return '';
    if (mark >= 80) return 'A';
    if (mark >= 65) return 'B';
    if (mark >= 50) return 'C';
    return 'F';
  }

  void addSubject(String name, double mark) {
    final newSubject = Subject(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      mark: mark,
    );
    _subjects.add(newSubject);
    _draftMark = null;
    notifyListeners();
  }

  void removeSubject(String id) {
    _subjects.removeWhere((subject) => subject.id == id);
    notifyListeners();
  }

  int get totalSubjects => _subjects.length;

  double get averageMark {
    if (_subjects.isEmpty) return 0.0;
    final totalMark = _subjects.map((s) => s.mark).reduce((a, b) => a + b);
    return totalMark / _subjects.length;
  }

  String get overallGrade {
    final avg = averageMark;
    if (avg >= 80) return 'A';
    if (avg >= 65) return 'B';
    if (avg >= 50) return 'C';
    return 'F';
  }

  List<Subject> get passingSubjects {
    return _subjects.where((s) => s.mark >= 50).toList();
  }
}
