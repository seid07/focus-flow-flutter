import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/timer_enums.dart';
import '../providers/timer_provider.dart';
import '../widgets/circular_timer.dart';
import '../widgets/quote_display.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isFullScreen = false;

  void _toggleFullScreen() {
    setState(() {
      _isFullScreen = !_isFullScreen;
    });
    if (_isFullScreen) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    } else {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final timerProvider = Provider.of<TimerProvider>(context);
    final isRunning = timerProvider.state == TimerState.running;
    final isPaused = timerProvider.state == TimerState.paused;

    return Scaffold(
      appBar: _isFullScreen
          ? null
          : AppBar(
              title: const Text('FocusFlow'),
              centerTitle: true,
              actions: [
                IconButton(
                  icon: const Icon(Icons.fullscreen),
                  onPressed: _toggleFullScreen,
                  tooltip: 'Focus Mode',
                ),
              ],
            ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            if (_isFullScreen)
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: IconButton(
                    icon: const Icon(Icons.fullscreen_exit),
                    onPressed: _toggleFullScreen,
                    iconSize: 32,
                  ),
                ),
              ),
            const Center(child: CircularTimer()),
            QuoteDisplay(isRunning: isRunning),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isRunning || isPaused)
                  FloatingActionButton(
                    heroTag: 'reset',
                    onPressed: () => timerProvider.reset(),
                    backgroundColor:
                        Theme.of(context).colorScheme.surfaceContainerHighest,
                    elevation: 0,
                    child: const Icon(Icons.stop),
                  ),
                const SizedBox(width: 24),
                FloatingActionButton.large(
                  heroTag: 'play_pause',
                  onPressed: () {
                    if (isRunning) {
                      timerProvider.pause();
                    } else {
                      timerProvider.start();
                    }
                  },
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  child: Icon(isRunning ? Icons.pause : Icons.play_arrow,
                      size: 36),
                ),
                const SizedBox(width: 24),
                if (isRunning || isPaused)
                  FloatingActionButton(
                    heroTag: 'skip',
                    onPressed: () => timerProvider.skipSession(),
                    backgroundColor:
                        Theme.of(context).colorScheme.surfaceContainerHighest,
                    elevation: 0,
                    child: const Icon(Icons.skip_next),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
