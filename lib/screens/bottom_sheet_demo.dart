import 'package:flutter/material.dart';
import '../widgets/demo_scaffold.dart';

class BottomSheetDemo extends StatefulWidget {
  const BottomSheetDemo({super.key});

  @override
  State<BottomSheetDemo> createState() => _BottomSheetDemoState();
}

class _BottomSheetDemoState extends State<BottomSheetDemo> {
  final List<String> _logs = [];

  String _timestamp() {
    final now = TimeOfDay.now();
    final h = now.hour.toString().padLeft(2, '0');
    final m = now.minute.toString().padLeft(2, '0');
    final s = DateTime.now().second.toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  void _showModalBottomSheet() {
    setState(() {
      _logs.add(
        '[${_timestamp()}] BottomSheet opened — showModalBottomSheet() called',
      );
    });
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Quick Actions',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.send),
                title: const Text('Transfer Money'),
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    _logs.add(
                      '[${_timestamp()}] BottomSheet — "Transfer Money" tapped — Navigator.pop() called',
                    );
                  });
                },
              ),
              ListTile(
                leading: const Icon(Icons.receipt_long),
                title: const Text('Pay Bills'),
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    _logs.add(
                      '[${_timestamp()}] BottomSheet — "Pay Bills" tapped — Navigator.pop() called',
                    );
                  });
                },
              ),
              ListTile(
                leading: const Icon(Icons.qr_code_scanner),
                title: const Text('Scan QR Code'),
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    _logs.add(
                      '[${_timestamp()}] BottomSheet — "Scan QR Code" tapped — Navigator.pop() called',
                    );
                  });
                },
              ),
              ListTile(
                leading: const Icon(Icons.history),
                title: const Text('Transaction History'),
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    _logs.add(
                      '[${_timestamp()}] BottomSheet — "Transaction History" tapped — Navigator.pop() called',
                    );
                  });
                },
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    ).whenComplete(() {
      setState(() {
        _logs.add(
          '[${_timestamp()}] BottomSheet dismissed',
        );
      });
    });
  }

  static const String _sourceCode = '''
showModalBottomSheet<void>(
  context: context,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(
        top: Radius.circular(20)),
  ),
  builder: (BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Quick Actions',
              style: TextStyle(fontSize: 20)),
          ListTile(
            leading: Icon(Icons.send),
            title: Text('Transfer Money'),
            onTap: () => Navigator.pop(context),
          ),
          // More items...
        ],
      ),
    );
  },
);''';

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'BottomSheet Demo',
      widgetName: 'BottomSheet',
      widgetType: 'StatefulWidget',
      bankingUseCase:
          'Used for quick action menus, payment options, and account selection overlays in a banking app.',
      sourceCode: _sourceCode,
      logs: _logs,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ElevatedButton.icon(
            onPressed: _showModalBottomSheet,
            icon: const Icon(Icons.vertical_align_bottom),
            label: const Text('Show Bottom Sheet'),
          ),
        ],
      ),
    );
  }
}
