import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:siddha_diagnostic_app/models/diagnostic_result.dart';
import 'package:siddha_diagnostic_app/models/dosha_type.dart';
import 'package:siddha_diagnostic_app/models/dosha_scores.dart';
import 'package:siddha_diagnostic_app/services/database_service.dart';
import 'package:siddha_diagnostic_app/screens/results_screen.dart';
import 'package:siddha_diagnostic_app/utils/app_localizations.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<DiagnosticResult> _results = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadResults();
  }

  Future<void> _loadResults() async {
    setState(() => _isLoading = true);
    try {
      final results = await DatabaseService.instance.getAllResults();
      setState(() {
        _results = results;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading results: $e')),
        );
      }
    }
  }

  Future<void> _deleteResult(DiagnosticResult result) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Result'),
        content: const Text('Are you sure you want to delete this diagnostic result?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await DatabaseService.instance.deleteResult(result.id);
      _loadResults();
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final isEnglish = Localizations.localeOf(context).languageCode == 'en';

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.history),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _results.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.history, size: 64, color: Colors.grey[400]),
                      const SizedBox(height: 16),
                      Text(
                        'No diagnostic results yet',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: Colors.grey[600],
                            ),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadResults,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _results.length,
                    itemBuilder: (context, index) {
                      final result = _results[index];
                      final dateFormat = DateFormat('MMM dd, yyyy • HH:mm');
                      
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: _getDoshaColor(result.dominantDosha),
                            child: Text(
                              result.dominantDosha.name[0],
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          title: Text(
                            isEnglish
                                ? result.dominantDosha.name
                                : result.dominantDosha.tamilName,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(dateFormat.format(result.timestamp)),
                              const SizedBox(height: 4),
                              Text(
                                isEnglish
                                    ? result.imbalanceLevel.name
                                    : result.imbalanceLevel.tamilName,
                                style: TextStyle(
                                  color: _getImbalanceColor(result.imbalanceLevel),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => _deleteResult(result),
                          ),
                          onTap: () {
                            // Navigate to results view
                            // In a full implementation, you'd pass the result
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ResultsScreen(),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
    );
  }

  Color _getDoshaColor(DoshaType dosha) {
    switch (dosha) {
      case DoshaType.vatham:
        return Colors.blue;
      case DoshaType.pitham:
        return Colors.red;
      case DoshaType.kapham:
        return Colors.green;
      case DoshaType.balanced:
        return Colors.teal;
    }
  }

  Color _getImbalanceColor(ImbalanceLevel level) {
    switch (level) {
      case ImbalanceLevel.normal:
        return Colors.green;
      case ImbalanceLevel.mild:
        return Colors.orange;
      case ImbalanceLevel.moderate:
        return Colors.deepOrange;
      case ImbalanceLevel.severe:
        return Colors.red;
    }
  }
}
