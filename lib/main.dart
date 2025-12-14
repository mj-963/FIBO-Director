import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'ui/screens/director_screen.dart';
import 'providers/history_provider.dart';

import 'package:logging/logging.dart';

void main() {
  Logger.root.level = Level.ALL; // defaults to Level.INFO
  Logger.root.onRecord.listen((record) {
    debugPrint('${record.level.name}: ${record.time}: ${record.message}');
    if (record.error != null) {
      debugPrint('Error: ${record.error}');
    }
  });
  runApp(const ProviderScope(child: FiboDirectorApp()));
}

class FiboDirectorApp extends ConsumerStatefulWidget {
  const FiboDirectorApp({super.key});

  @override
  ConsumerState<FiboDirectorApp> createState() => _FiboDirectorAppState();
}

class _FiboDirectorAppState extends ConsumerState<FiboDirectorApp> {
  @override
  void initState() {
    super.initState();
    // Initialize history service
    Future.microtask(() {
      ref.read(historyProvider.notifier).init();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fibo Director',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.cyanAccent,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme),
      ),
      home: const DirectorScreen(),
    );
  }
}
