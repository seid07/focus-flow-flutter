import 'dart:math';
import 'package:flutter/material.dart';
import '../utils/quotes.dart';

class QuoteDisplay extends StatefulWidget {
  final bool isRunning;
  const QuoteDisplay({super.key, required this.isRunning});

  @override
  State<QuoteDisplay> createState() => _QuoteDisplayState();
}

class _QuoteDisplayState extends State<QuoteDisplay> {
  late String _currentQuote;

  @override
  void initState() {
    super.initState();
    _setRandomQuote();
  }

  @override
  void didUpdateWidget(QuoteDisplay oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Change quote when timer starts
    if (widget.isRunning && !oldWidget.isRunning) {
      _setRandomQuote();
    }
  }

  void _setRandomQuote() {
    setState(() {
      _currentQuote =
          motivationalQuotes[Random().nextInt(motivationalQuotes.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(seconds: 1),
      child: Padding(
        key: ValueKey<String>(_currentQuote),
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Text(
          '"$_currentQuote"',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 15,
            fontStyle: FontStyle.italic,
            color: Theme.of(
              context,
              // ignore: deprecated_member_use
            ).textTheme.bodyMedium?.color?.withOpacity(0.7),
          ),
        ),
      ),
    );
  }
}
