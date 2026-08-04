import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'presentation/screens/game_screen.dart';
import 'presentation/widgets/loading_screen.dart';
import 'presentation/providers/storage_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(const EvolutionRunnerApp());
}

class EvolutionRunnerApp extends StatelessWidget {
  const EvolutionRunnerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp(
        title: 'Evolution runner',
        debugShowCheckedModeBanner: false,
        home: const GameInitializationWrapper(),
      ),
    );
  }
}

class GameInitializationWrapper extends ConsumerWidget {
  const GameInitializationWrapper({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final storageAsyncValue = ref.watch(storageRepositoryProvider);

    return storageAsyncValue.when(
      data: (_) => const GameScreen(),
      loading: () => const LoadingScreen(),
      error: (err, stack) {
        // Show game screen even if storage fails to load
        return const GameScreen();
      },
    );
  }
}
