import 'package:flutter/material.dart';
import '../widgets/demo_scaffold.dart';

class ElevatedButtonDemo extends StatefulWidget {
  const ElevatedButtonDemo({super.key});

  @override
  State<ElevatedButtonDemo> createState() => _ElevatedButtonDemoState();
}

class _ElevatedButtonDemoState extends State<ElevatedButtonDemo> {
  int _pressCount = 0;
  final List<String> _logs = [];

  String _timestamp() {
    final now = TimeOfDay.now();
    final h = now.hour.toString().padLeft(2, '0');
    final m = now.minute.toString().padLeft(2, '0');
    final s = DateTime.now().second.toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  void _onPressed() {
    setState(() {
      _pressCount++;
      _logs.add(
        '[${_timestamp()}] ElevatedButton pressed — onPressed() called — setState() triggered (count: $_pressCount)',
      );
    });
  }

  static const String _sourceCode = '''
ElevatedButton(
  onPressed: () {
    setState(() {
      _pressCount++;
    });
  },
  child: Text('Pressed \$_pressCount times'),
)''';

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'ElevatedButton Demo',
      widgetName: 'ElevatedButton',
      widgetType: 'StatefulWidget',
      bankingUseCase:
          'Used for primary actions like "Transfer Funds" or "Confirm Payment" in a banking app.',
      sourceCode: _sourceCode,
      logs: _logs,
      child: Center(
        child: ElevatedButton(
          onPressed: _onPressed,
          child: Text('Pressed $_pressCount times'),
        ),
      ),
    );
  }
}
