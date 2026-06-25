import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<SettingsProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const _SectionHeader(title: "Timer Durations"),
          _SliderTile(
            title: 'Focus Time',
            value: settings.focusMinutes.toDouble(),
            min: 5,
            max: 60,
            unit: 'min',
            onChanged: (val) => settings.setFocusMinutes(val.toInt()),
          ),
          _SliderTile(
            title: 'Break Time',
            value: settings.breakMinutes.toDouble(),
            min: 1,
            max: 30,
            unit: 'min',
            onChanged: (val) => settings.setBreakMinutes(val.toInt()),
          ),
          const Divider(height: 40),
          const _SectionHeader(title: "Preferences"),
          SwitchListTile(
            title: const Text("Notifications"),
            subtitle: const Text("Alert when timer completes"),
            secondary: const Icon(Icons.notifications_active_outlined),
            value: settings.notificationsEnabled,
            onChanged: settings.toggleNotifications,
          ),
          SwitchListTile(
            title: const Text("Dark Mode"),
            subtitle: const Text("Toggle dark theme"),
            secondary: const Icon(Icons.dark_mode_outlined),
            value: settings.isDarkMode,
            onChanged: settings.toggleDarkMode,
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.primary,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _SliderTile extends StatelessWidget {
  final String title;
  final double value;
  final double min;
  final double max;
  final String unit;
  final ValueChanged<double> onChanged;

  const _SliderTile({
    required this.title,
    required this.value,
    required this.min,
    required this.max,
    required this.unit,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontSize: 16)),
              Text(
                "${value.toInt()} $unit",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Slider(
            value: value,
            min: min,
            max: max,
            divisions: (max - min).toInt(),
            label: "${value.toInt()} $unit",
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
