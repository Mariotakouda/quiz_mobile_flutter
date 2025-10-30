import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/phase.dart';
import '../models/theme.dart';
import '../models/question.dart';

class DataProvider extends ChangeNotifier {
  final ApiService apiService;

  DataProvider({required this.apiService});

  List<Phase> _phases = [];
  List<ThemeModel> _themes = [];
  List<Question> _questions = [];

  List<Phase> get phases => _phases;
  List<ThemeModel> get themes => _themes;
  List<Question> get questions => _questions;

  Future<void> loadPhases() async {
    try {
      final data = await apiService.getPhases();
      _phases = data.map((json) => Phase.fromJson(json)).toList();
      notifyListeners();
    } catch (e) {
      _phases = [];
      notifyListeners();
    }
  }

  Future<void> loadThemes(int phaseId) async {
    try {
      final data = await apiService.getThemes(phaseId);
      _themes = data.map((json) => ThemeModel.fromJson(json)).toList();
      notifyListeners();
    } catch (e) {
      _themes = [];
      notifyListeners();
    }
  }

  Future<void> loadQuestions(int themeId) async {
    try {
      final data = await apiService.getQuestions(themeId);
      _questions = data.map((json) => Question.fromJson(json)).toList();
      notifyListeners();
    } catch (e) {
      _questions = [];
      notifyListeners();
    }
  }

  void clear() {
    _phases = [];
    _themes = [];
    _questions = [];
    notifyListeners();
  }
}
