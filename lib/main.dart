import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';
import 'core/utils/app_logger.dart';


Future<void> main() async {
  try {
    AppLogger().i('Starting application initialization');

    WidgetsFlutterBinding.ensureInitialized();

    AppLogger().i('App initialization complete, launching app');

    // Run the app
    runApp(
      const ProviderScope(
        child: MyApp(),
      ),
    );
  } catch (e, stackTrace) {
    // Log any initialization errors
    AppLogger().e(
      'Error during initialization',
      error: e,
      stackTrace: stackTrace,
    );
    rethrow;
  }
}
