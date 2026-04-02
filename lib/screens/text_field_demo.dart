import 'package:flutter/material.dart';
import '../widgets/demo_scaffold.dart';

class TextFieldDemo extends StatefulWidget {
  const TextFieldDemo({super.key});

  @override
  State<TextFieldDemo> createState() => _TextFieldDemoState();
}

class _TextFieldDemoState extends State<TextFieldDemo> {
  final TextEditingController _controller = TextEditingController();
  String _currentValue = '';
  final List<String> _logs = [];

  String _timestamp() {
    final now = TimeOfDay.now();
    final h = now.hour.toString().padLeft(2, '0');
    final m = now.minute.toString().padLeft(2, '0');
    final s = DateTime.now().second.toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  void _onChanged(String value) {
    setState(() {
      _currentValue = value;
      _logs.add(
        '[${_timestamp()}] TextField changed — onChanged() called — value: "$value"',
      );
    });
  }

  void _onSubmitted(String value) {
    setState(() {
      _logs.add(
        '[${_timestamp()}] TextField submitted — onSubmitted() called — final value: "$value"',
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  static const String _sourceCode = '''
TextField(
  controller: _controller,
  decoration: InputDecoration(
    labelText: 'Enter text',
    hintText: 'Type something...',
    border: OutlineInputBorder(),
    prefixIcon: Icon(Icons.edit),
  ),
  onChanged: (value) {
    setState(() {
      _currentValue = value;
    });
  },
  onSubmitted: (value) {
    // Handle submission
  },
)''';

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'TextField Demo',
      widgetName: 'TextField',
      widgetType: 'StatefulWidget',
      bankingUseCase:
          'Used for account number input, search fields, and transfer amount entry in a banking app.',
      sourceCode: _sourceCode,
      logs: _logs,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Enter text',
                hintText: 'Type something...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.edit),
              ),
              onChanged: _onChanged,
              onSubmitted: _onSubmitted,
            ),
            const SizedBox(height: 12),
            Text(
              'Current value: $_currentValue',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
