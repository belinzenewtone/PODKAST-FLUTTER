import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/app.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/audio/adapters/just_audio_engine.dart';
import 'package:podcast_player/audio/handlers/podcast_audio_handler.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final engine = JustAudioEngine();
  await PodcastAudioHandler.initializeIfSupported(engine);

  runApp(
    ProviderScope(
      overrides: [audioEngineProvider.overrideWithValue(engine)],
      child: const PodcastApp(),
    ),
  );
}
