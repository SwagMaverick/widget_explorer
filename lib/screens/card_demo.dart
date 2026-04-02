import 'package:flutter/material.dart';
import '../widgets/demo_scaffold.dart';

class CardDemo extends StatefulWidget {
  const CardDemo({super.key});

  @override
  State<CardDemo> createState() => _CardDemoState();
}

class _CardDemoState extends State<CardDemo> {
  double _elevation = 4;
  bool _outlined = false;
  final List<String> _logs = [];

  String _timestamp() {
    final now = TimeOfDay.now();
    final h = now.hour.toString().padLeft(2, '0');
    final m = now.minute.toString().padLeft(2, '0');
    final s = DateTime.now().second.toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  static const String _sourceCode = '''
Card(
  elevation: _elevation,
  shape: _outlined
      ? RoundedRectangleBorder(
          side: BorderSide(color: Colors.grey),
          borderRadius: BorderRadius.circular(12),
        )
      : RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
  child: Padding(
    padding: EdgeInsets.all(16),
    child: Column(
      children: [
        ListTile(
          leading: Icon(Icons.account_balance),
          title: Text('Savings Account'),
          subtitle: Text('**** 4829'),
        ),
        Text('\$12,450.00',
            style: TextStyle(fontSize: 24)),
      ],
    ),
  ),
)''';

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Card Demo',
      widgetName: 'Card',
      widgetType: 'StatelessWidget',
      bankingUseCase:
          'Used for account summary cards, transaction details, and balance display in a banking app.',
      sourceCode: _sourceCode,
      logs: _logs,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Card(
            elevation: _elevation,
            shape: _outlined
                ? RoundedRectangleBorder(
                    side: const BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                  )
                : RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListTile(
                    leading: const Icon(Icons.account_balance),
                    title: const Text('Savings Account'),
                    subtitle: const Text('**** 4829'),
                    trailing: IconButton(
                      icon: const Icon(Icons.more_vert),
                      onPressed: () {
                        setState(() {
                          _logs.add(
                            '[${_timestamp()}] Card action tapped — IconButton.onPressed() called',
                          );
                        });
                      },
                    ),
                  ),
                  const Divider(),
                  Center(
                    child: Text(
                      '\$12,450.00',
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Elevation: '),
              Slider(
                value: _elevation,
                min: 0,
                max: 12,
                divisions: 12,
                label: _elevation.toStringAsFixed(0),
                onChanged: (value) {
                  setState(() {
                    _elevation = value;
                    _logs.add(
                      '[${_timestamp()}] Card elevation changed — value: ${value.toStringAsFixed(0)}',
                    );
                  });
                },
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Outlined: '),
              Switch(
                value: _outlined,
                onChanged: (value) {
                  setState(() {
                    _outlined = value;
                    _logs.add(
                      '[${_timestamp()}] Card style toggled — outlined: $value',
                    );
                  });
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
