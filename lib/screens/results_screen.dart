import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import 'package:siddha_diagnostic_app/models/dosha_type.dart';
import 'package:siddha_diagnostic_app/providers/diagnostic_provider.dart';
import 'package:siddha_diagnostic_app/screens/welcome_screen.dart';
import 'package:siddha_diagnostic_app/utils/app_localizations.dart';
import 'package:siddha_diagnostic_app/services/export_service.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DiagnosticProvider>(context);
    final result = provider.currentResult;
    final isEnglish = Localizations.localeOf(context).languageCode == 'en';
    final localizations = AppLocalizations.of(context)!;

    if (result == null) {
      return Scaffold(
        appBar: AppBar(title: Text(localizations.results)),
        body: const Center(child: Text('No results available')),
      );
    }

    final scores = result.scores.normalized;

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.results),
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: () => ExportService.exportToPDF(context, result),
            tooltip: localizations.exportPdf,
          ),
          IconButton(
            icon: const Icon(Icons.table_chart),
            onPressed: () => ExportService.exportToCSV(context, result),
            tooltip: localizations.exportCsv,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Dosha Balance Chart
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dosha Balance',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      height: 200,
                      child: BarChart(
                        BarChartData(
                          alignment: BarChartAlignment.spaceAround,
                          maxY: 100,
                          barTouchData: BarTouchData(enabled: false),
                          titlesData: FlTitlesData(
                            show: true,
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, meta) {
                                  switch (value.toInt()) {
                                    case 0:
                                      return const Text('Vatham');
                                    case 1:
                                      return const Text('Pitham');
                                    case 2:
                                      return const Text('Kapham');
                                    default:
                                      return const Text('');
                                  }
                                },
                              ),
                            ),
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 40,
                                getTitlesWidget: (value, meta) {
                                  return Text('${value.toInt()}%');
                                },
                              ),
                            ),
                            topTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            rightTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                          ),
                          borderData: FlBorderData(show: false),
                          barGroups: [
                            BarChartGroupData(
                              x: 0,
                              barRods: [
                                BarChartRodData(
                                  toY: scores.vatham,
                                  color: Colors.blue,
                                  width: 40,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(4),
                                  ),
                                ),
                              ],
                            ),
                            BarChartGroupData(
                              x: 1,
                              barRods: [
                                BarChartRodData(
                                  toY: scores.pitham,
                                  color: Colors.red,
                                  width: 40,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(4),
                                  ),
                                ),
                              ],
                            ),
                            BarChartGroupData(
                              x: 2,
                              barRods: [
                                BarChartRodData(
                                  toY: scores.kapham,
                                  color: Colors.green,
                                  width: 40,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(4),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Diagnosis Summary
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Diagnosis Summary',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 16),
                    _buildSummaryRow(
                      context,
                      isEnglish ? localizations.dominantDosha : 'முதன்மை தோஷா',
                      isEnglish
                          ? result.dominantDosha.name
                          : result.dominantDosha.tamilName,
                      _getDoshaColor(result.dominantDosha),
                    ),
                    if (result.secondaryDosha != null)
                      _buildSummaryRow(
                        context,
                        isEnglish
                            ? localizations.secondaryDosha
                            : 'இரண்டாம் நிலை தோஷா',
                        isEnglish
                            ? result.secondaryDosha!.name
                            : result.secondaryDosha!.tamilName,
                        _getDoshaColor(result.secondaryDosha!),
                      ),
                    _buildSummaryRow(
                      context,
                      isEnglish
                          ? localizations.imbalanceLevel
                          : 'சமநிலைக்கோட்ட நிலை',
                      isEnglish
                          ? result.imbalanceLevel.name
                          : result.imbalanceLevel.tamilName,
                      _getImbalanceColor(result.imbalanceLevel),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Score Details
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Detailed Scores',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 16),
                    _buildScoreDetail(context, 'Vatham', scores.vatham, Colors.blue),
                    _buildScoreDetail(context, 'Pitham', scores.pitham, Colors.red),
                    _buildScoreDetail(context, 'Kapham', scores.kapham, Colors.green),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Actions
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  provider.reset();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const WelcomeScreen()),
                    (route) => false,
                  );
                },
                icon: const Icon(Icons.home),
                label: const Text('Back to Home'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(
    BuildContext context,
    String label,
    String value,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: color),
            ),
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreDetail(
    BuildContext context,
    String dosha,
    double score,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                dosha,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
              Text(
                '${score.toStringAsFixed(1)}%',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: score / 100,
            backgroundColor: color.withOpacity(0.2),
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 8,
          ),
        ],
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
