import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:siddha_diagnostic_app/services/database_service.dart';
import 'package:siddha_diagnostic_app/services/diagnostic_service.dart';
import 'package:siddha_diagnostic_app/services/naadi_service.dart';
import 'package:siddha_diagnostic_app/providers/app_language_provider.dart';
import 'package:siddha_diagnostic_app/providers/diagnostic_provider.dart';
import 'package:siddha_diagnostic_app/screens/welcome_screen.dart';
import 'package:siddha_diagnostic_app/utils/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize database
  await DatabaseService.instance.initDatabase();
  
  runApp(const SiddhaDiagnosticApp());
}

class SiddhaDiagnosticApp extends StatelessWidget {
  const SiddhaDiagnosticApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppLanguageProvider()),
        ChangeNotifierProvider(create: (_) => DiagnosticProvider()),
        Provider(create: (_) => DiagnosticService()),
        Provider(create: (_) => NaadiService()),
      ],
      child: Consumer<AppLanguageProvider>(
        builder: (context, languageProvider, _) {
          return MaterialApp(
            title: 'Siddha Diagnostic App',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              primarySwatch: Colors.teal,
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.teal,
                brightness: Brightness.light,
              ),
              useMaterial3: true,
              fontFamily: 'Roboto',
            ),
            locale: languageProvider.locale,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en', ''),
              Locale('ta', ''),
            ],
            home: const WelcomeScreen(),
          );
        },
      ),
    );
  }
}
