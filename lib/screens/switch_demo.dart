import 'package:flutter/material.dart';
import '../widgets/demo_scaffold.dart';

class SwitchDemo extends StatefulWidget {
  const SwitchDemo({super.key});

  @override
  State<SwitchDemo> createState() => _SwitchDemoState();
}

class _SwitchDemoState extends State<SwitchDemo> {
  bool _isOn = false;
  final List<String> _logs = [];

  String _timestamp() {
    final now = TimeOfDay.now();
    final h = now.hour.toString().padLeft(2, '0');
    final m = now.minute.toString().padLeft(2, '0');
    final s = DateTime.now().second.toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  void _onChanged(bool value) {
    setState(() {
      _isOn = value;
      _logs.add(
        '[${_timestamp()}] Switch toggled — onChanged() called — setState() triggered — value: $value',
      );
    });
  }

  static const String _sourceCode = '''
Switch(
  value: _isOn,
  onChanged: (bool value) {
    setState(() {
      _isOn = value;
    });
  },
)''';

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Switch Demo',
      widgetName: 'Switch',
      widgetType: 'StatefulWidget',
      bankingUseCase:
          'Used for toggling features like push notifications, biometric login, or dark mode in a banking app.',
      sourceCode: _sourceCode,
      logs: _logs,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _isOn ? 'ON' : 'OFF',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: _isOn ? Colors.green : Colors.grey,
                    ),
              ),
              const SizedBox(width: 16),
              Switch(
                value: _isOn,
                onChanged: _onChanged,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Push notifications are ${_isOn ? "enabled" : "disabled"}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
