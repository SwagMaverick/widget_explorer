import 'package:flutter/material.dart';
import '../widgets/demo_scaffold.dart';

class SnackBarDemo extends StatefulWidget {
  const SnackBarDemo({super.key});

  @override
  State<SnackBarDemo> createState() => _SnackBarDemoState();
}

class _SnackBarDemoState extends State<SnackBarDemo> {
  final List<String> _logs = [];

  String _timestamp() {
    final now = TimeOfDay.now();
    final h = now.hour.toString().padLeft(2, '0');
    final m = now.minute.toString().padLeft(2, '0');
    final s = DateTime.now().second.toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  void _showBasicSnackBar() {
    setState(() {
      _logs.add(
        '[${_timestamp()}] SnackBar shown — ScaffoldMessenger.showSnackBar() called',
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Transfer completed successfully!'),
        duration: Duration(seconds: 3),
      ),
    );
  }

  void _showActionSnackBar() {
    setState(() {
      _logs.add(
        '[${_timestamp()}] SnackBar with action shown — ScaffoldMessenger.showSnackBar() called',
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Payment of \$250.00 sent'),
        duration: const Duration(seconds: 5),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () {
            setState(() {
              _logs.add(
                '[${_timestamp()}] SnackBar action "UNDO" pressed — onPressed() called',
              );
            });
          },
        ),
      ),
    );
  }

  void _showErrorSnackBar() {
    setState(() {
      _logs.add(
        '[${_timestamp()}] Error SnackBar shown — ScaffoldMessenger.showSnackBar() called',
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Transaction failed. Please try again.'),
        backgroundColor: Colors.red.shade700,
        duration: const Duration(seconds: 4),
        action: SnackBarAction(
          label: 'RETRY',
          textColor: Colors.white,
          onPressed: () {
            setState(() {
              _logs.add(
                '[${_timestamp()}] SnackBar action "RETRY" pressed — onPressed() called',
              );
            });
          },
        ),
      ),
    );
  }

  static const String _sourceCode = '''
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('Transfer completed!'),
    duration: Duration(seconds: 3),
    action: SnackBarAction(
      label: 'UNDO',
      onPressed: () {
        // Undo the action
      },
    ),
  ),
);''';

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'SnackBar Demo',
      widgetName: 'SnackBar',
      widgetType: 'StatelessWidget',
      bankingUseCase:
          'Used for transaction confirmations, error messages, and undo prompts in a banking app.',
      sourceCode: _sourceCode,
      logs: _logs,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ElevatedButton.icon(
            onPressed: _showBasicSnackBar,
            icon: const Icon(Icons.check_circle),
            label: const Text('Show Success SnackBar'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _showActionSnackBar,
            icon: const Icon(Icons.undo),
            label: const Text('Show SnackBar with Action'),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _showErrorSnackBar,
            icon: const Icon(Icons.error),
            label: const Text('Show Error SnackBar'),
          ),
        ],
      ),
    );
  }
}
