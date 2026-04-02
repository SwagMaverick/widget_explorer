import 'package:flutter/material.dart';
import '../widgets/demo_scaffold.dart';

class CheckboxDemo extends StatefulWidget {
  const CheckboxDemo({super.key});

  @override
  State<CheckboxDemo> createState() => _CheckboxDemoState();
}

class _CheckboxDemoState extends State<CheckboxDemo> {
  bool _agreeTerms = false;
  bool _enableNotifications = false;
  bool _rememberMe = true;
  final List<String> _logs = [];

  String _timestamp() {
    final now = TimeOfDay.now();
    final h = now.hour.toString().padLeft(2, '0');
    final m = now.minute.toString().padLeft(2, '0');
    final s = DateTime.now().second.toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  void _onAgreeChanged(bool? value) {
    setState(() {
      _agreeTerms = value ?? false;
      _logs.add(
        '[${_timestamp()}] Checkbox "Agree to Terms" — onChanged() called — setState() triggered — value: $_agreeTerms',
      );
    });
  }

  void _onNotificationsChanged(bool? value) {
    setState(() {
      _enableNotifications = value ?? false;
      _logs.add(
        '[${_timestamp()}] Checkbox "Enable Notifications" — onChanged() called — setState() triggered — value: $_enableNotifications',
      );
    });
  }

  void _onRememberChanged(bool? value) {
    setState(() {
      _rememberMe = value ?? false;
      _logs.add(
        '[${_timestamp()}] Checkbox "Remember Me" — onChanged() called — setState() triggered — value: $_rememberMe',
      );
    });
  }

  static const String _sourceCode = '''
CheckboxListTile(
  title: Text('Agree to Terms'),
  value: _agreeTerms,
  onChanged: (bool? value) {
    setState(() {
      _agreeTerms = value ?? false;
    });
  },
)''';

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Checkbox Demo',
      widgetName: 'Checkbox',
      widgetType: 'StatefulWidget',
      bankingUseCase:
          'Used for "Agree to Terms & Conditions", "Remember Me" on login, and opt-in preferences in a banking app.',
      sourceCode: _sourceCode,
      logs: _logs,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CheckboxListTile(
            title: const Text('Agree to Terms & Conditions'),
            value: _agreeTerms,
            onChanged: _onAgreeChanged,
          ),
          CheckboxListTile(
            title: const Text('Enable Notifications'),
            value: _enableNotifications,
            onChanged: _onNotificationsChanged,
          ),
          CheckboxListTile(
            title: const Text('Remember Me'),
            value: _rememberMe,
            onChanged: _onRememberChanged,
          ),
        ],
      ),
    );
  }
}
