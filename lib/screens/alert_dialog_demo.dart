import 'package:flutter/material.dart';
import '../widgets/demo_scaffold.dart';

class AlertDialogDemo extends StatefulWidget {
  const AlertDialogDemo({super.key});

  @override
  State<AlertDialogDemo> createState() => _AlertDialogDemoState();
}

class _AlertDialogDemoState extends State<AlertDialogDemo> {
  final List<String> _logs = [];

  String _timestamp() {
    final now = TimeOfDay.now();
    final h = now.hour.toString().padLeft(2, '0');
    final m = now.minute.toString().padLeft(2, '0');
    final s = DateTime.now().second.toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  void _showBasicDialog() {
    setState(() {
      _logs.add(
        '[${_timestamp()}] AlertDialog opened — showDialog() called',
      );
    });
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Transfer'),
          content: const Text(
            'Are you sure you want to transfer \$500.00 to Account ****4829?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  _logs.add(
                    '[${_timestamp()}] AlertDialog — "Cancel" pressed — Navigator.pop() called',
                  );
                });
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  _logs.add(
                    '[${_timestamp()}] AlertDialog — "Confirm" pressed — Navigator.pop() called — transfer confirmed',
                  );
                });
              },
              child: const Text('Confirm'),
            ),
          ],
        );
      },
    );
  }

  void _showWarningDialog() {
    setState(() {
      _logs.add(
        '[${_timestamp()}] Warning AlertDialog opened — showDialog() called',
      );
    });
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          icon: const Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 48),
          title: const Text('Suspicious Activity'),
          content: const Text(
            'We detected unusual activity on your account. Please verify your recent transactions.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  _logs.add(
                    '[${_timestamp()}] Warning Dialog — "Review Later" pressed',
                  );
                });
              },
              child: const Text('Review Later'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  _logs.add(
                    '[${_timestamp()}] Warning Dialog — "Review Now" pressed',
                  );
                });
              },
              child: const Text('Review Now'),
            ),
          ],
        );
      },
    );
  }

  static const String _sourceCode = '''
showDialog<void>(
  context: context,
  builder: (BuildContext context) {
    return AlertDialog(
      title: Text('Confirm Transfer'),
      content: Text(
        'Are you sure you want to transfer'
        ' \\\$500.00 to Account ****4829?',
      ),
      actions: [
        TextButton(
          onPressed: () =>
              Navigator.of(context).pop(),
          child: Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () =>
              Navigator.of(context).pop(),
          child: Text('Confirm'),
        ),
      ],
    );
  },
);''';

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'AlertDialog Demo',
      widgetName: 'AlertDialog',
      widgetType: 'StatelessWidget',
      bankingUseCase:
          'Used for transfer confirmations, security warnings, and logout prompts in a banking app.',
      sourceCode: _sourceCode,
      logs: _logs,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ElevatedButton.icon(
            onPressed: _showBasicDialog,
            icon: const Icon(Icons.send),
            label: const Text('Show Transfer Confirmation'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _showWarningDialog,
            icon: const Icon(Icons.warning_amber_rounded),
            label: const Text('Show Security Warning'),
          ),
        ],
      ),
    );
  }
}
