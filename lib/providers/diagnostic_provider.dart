import 'package:flutter/foundation.dart';
import 'package:siddha_diagnostic_app/models/diagnostic_question.dart';
import 'package:siddha_diagnostic_app/models/diagnostic_result.dart';

class DiagnosticProvider extends ChangeNotifier {
  final Map<int, int> _selectedAnswers = {};
  List<DiagnosticQuestion> _questions = [];
  DiagnosticResult? _currentResult;
  bool _isDiagnosisComplete = false;

  Map<int, int> get selectedAnswers => _selectedAnswers;
  List<DiagnosticQuestion> get questions => _questions;
  DiagnosticResult? get currentResult => _currentResult;
  bool get isDiagnosisComplete => _isDiagnosisComplete;

  void setQuestions(List<DiagnosticQuestion> questions) {
    _questions = questions;
    notifyListeners();
  }

  void setAnswer(int questionId, int optionIndex) {
    _selectedAnswers[questionId] = optionIndex;
    notifyListeners();
  }

  void setResult(DiagnosticResult result) {
    _currentResult = result;
    _isDiagnosisComplete = true;
    notifyListeners();
  }

  void reset() {
    _selectedAnswers.clear();
    _currentResult = null;
    _isDiagnosisComplete = false;
    notifyListeners();
  }

  bool isQuestionAnswered(int questionId) {
    return _selectedAnswers.containsKey(questionId);
  }
}
