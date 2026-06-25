import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/timer_enums.dart';
import '../providers/timer_provider.dart';

class CircularTimer extends StatelessWidget {
  const CircularTimer({super.key});

  String _formatTime(int seconds) {
    int m = seconds ~/ 60;
    int s = seconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TimerProvider>(
      builder: (context, timerProvider, child) {
        double progress =
            timerProvider.remainingSeconds / timerProvider.totalSeconds;
        String timeString = _formatTime(timerProvider.remainingSeconds);

        Color activeColor = timerProvider.mode == TimerMode.focus
            ? Colors.blueAccent
            : Colors.greenAccent;

        return Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 280,
              height: 280,
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: progress, end: progress),
                duration: const Duration(seconds: 1),
                builder: (context, value, _) {
                  return CircularProgressIndicator(
                    value: value,
                    strokeWidth: 16,
                    strokeCap: StrokeCap.round,
                    backgroundColor: Theme.of(
                      context,
                      // ignore: deprecated_member_use
                    ).dividerColor.withOpacity(0.1),
                    valueColor: AlwaysStoppedAnimation(activeColor),
                  );
                },
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  timerProvider.mode == TimerMode.focus ? "FOCUS" : "BREAK",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 2,
                    color: activeColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  timeString,
                  style: const TextStyle(
                    fontSize: 72,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
