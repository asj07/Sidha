import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:siddha_diagnostic_app/models/diagnostic_question.dart';
import 'package:siddha_diagnostic_app/providers/diagnostic_provider.dart';
import 'package:siddha_diagnostic_app/services/diagnostic_service.dart';
import 'package:siddha_diagnostic_app/services/database_service.dart';
import 'package:siddha_diagnostic_app/screens/results_screen.dart';
import 'package:siddha_diagnostic_app/utils/app_localizations.dart';

class DiagnosticFlowScreen extends StatefulWidget {
  const DiagnosticFlowScreen({super.key});

  @override
  State<DiagnosticFlowScreen> createState() => _DiagnosticFlowScreenState();
}

class _DiagnosticFlowScreenState extends State<DiagnosticFlowScreen> {
  int _currentQuestionIndex = 0;
  late List<DiagnosticQuestion> _questions;
  final DiagnosticService _diagnosticService = DiagnosticService();

  @override
  void initState() {
    super.initState();
    _questions = _diagnosticService.getDiagnosticQuestions();
    final provider = Provider.of<DiagnosticProvider>(context, listen: false);
    provider.setQuestions(_questions);
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
      });
    } else {
      _submitDiagnosis();
    }
  }

  void _previousQuestion() {
    if (_currentQuestionIndex > 0) {
      setState(() {
        _currentQuestionIndex--;
      });
    }
  }

  Future<void> _submitDiagnosis() async {
    final provider = Provider.of<DiagnosticProvider>(context, listen: false);
    final selectedAnswers = provider.selectedAnswers;

    if (selectedAnswers.length < _questions.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please answer all questions')),
      );
      return;
    }

    // Generate result
    final result = _diagnosticService.generateResult(
      selectedAnswers: selectedAnswers,
    );

    // Save to database
    await DatabaseService.instance.saveDiagnosticResult(result);

    // Set result in provider
    provider.setResult(result);

    // Navigate to results
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const ResultsScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final provider = Provider.of<DiagnosticProvider>(context);
    final question = _questions[_currentQuestionIndex];
    final isEnglish = Localizations.localeOf(context).languageCode == 'en';

    return Scaffold(
      appBar: AppBar(
        title: Text('Question ${_currentQuestionIndex + 1}/${_questions.length}'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            provider.reset();
            Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        children: [
          LinearProgressIndicator(
            value: (_currentQuestionIndex + 1) / _questions.length,
            backgroundColor: Colors.grey[200],
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isEnglish ? question.questionEn : question.questionTa,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 32),
                  ...question.options.asMap().entries.map((entry) {
                    final index = entry.key;
                    final option = entry.value;
                    final isSelected = provider.selectedAnswers[question.id] == index;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Card(
                        elevation: isSelected ? 4 : 1,
                        color: isSelected
                            ? Theme.of(context).primaryColor.withOpacity(0.1)
                            : null,
                        child: InkWell(
                          onTap: () {
                            provider.setAnswer(question.id, index);
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Row(
                              children: [
                                Radio<int>(
                                  value: index,
                                  groupValue: provider.selectedAnswers[question.id],
                                  onChanged: (value) {
                                    if (value != null) {
                                      provider.setAnswer(question.id, value);
                                    }
                                  },
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    isEnglish ? option.optionEn : option.optionTa,
                                    style: Theme.of(context).textTheme.bodyLarge,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton.icon(
                  onPressed: _currentQuestionIndex > 0 ? _previousQuestion : null,
                  icon: const Icon(Icons.arrow_back),
                  label: Text(localizations.previous),
                ),
                ElevatedButton.icon(
                  onPressed: provider.isQuestionAnswered(question.id)
                      ? _nextQuestion
                      : null,
                  icon: Icon(_currentQuestionIndex == _questions.length - 1
                      ? Icons.check
                      : Icons.arrow_forward),
                  label: Text(_currentQuestionIndex == _questions.length - 1
                      ? localizations.submit
                      : localizations.next),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
