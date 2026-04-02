import 'package:flutter/material.dart';
import '../widgets/demo_scaffold.dart';

class SliderDemo extends StatefulWidget {
  const SliderDemo({super.key});

  @override
  State<SliderDemo> createState() => _SliderDemoState();
}

class _SliderDemoState extends State<SliderDemo> {
  double _value = 50;
  final List<String> _logs = [];

  String _timestamp() {
    final now = TimeOfDay.now();
    final h = now.hour.toString().padLeft(2, '0');
    final m = now.minute.toString().padLeft(2, '0');
    final s = DateTime.now().second.toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  void _onChanged(double value) {
    setState(() {
      _value = value;
      _logs.add(
        '[${_timestamp()}] Slider changed — onChanged() called — setState() triggered — value: ${value.toStringAsFixed(1)}',
      );
    });
  }

  static const String _sourceCode = '''
Slider(
  value: _value,
  min: 0,
  max: 100,
  divisions: 100,
  label: _value.toStringAsFixed(1),
  onChanged: (double value) {
    setState(() {
      _value = value;
    });
  },
)''';

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Slider Demo',
      widgetName: 'Slider',
      widgetType: 'StatefulWidget',
      bankingUseCase:
          'Used for selecting loan amounts, setting budget limits, or adjusting savings goals in a banking app.',
      sourceCode: _sourceCode,
      logs: _logs,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _value.toStringAsFixed(1),
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Slider(
            value: _value,
            min: 0,
            max: 100,
            divisions: 100,
            label: _value.toStringAsFixed(1),
            onChanged: _onChanged,
          ),
          Text(
            'Budget limit: \$${_value.toStringAsFixed(0)}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
