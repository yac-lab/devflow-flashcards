import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'screens/splash_screen.dart';
import 'services/api_service.dart';
import 'services/prefs_service.dart';
import 'state/flashcard_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DevFlowApp());
}

class DevFlowApp extends StatelessWidget {
  const DevFlowApp({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => FlashcardProvider(
      apiService: ApiService(),
      prefsService: PrefsService(),
    )..init(),
    child: MaterialApp(
      title: 'DevFlow',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: false,
        textTheme: GoogleFonts.nunitoTextTheme(),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.green.shade400,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const SplashScreen(),
    ),
  );
}
