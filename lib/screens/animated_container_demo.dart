import 'package:flutter/material.dart';
import '../widgets/demo_scaffold.dart';

class AnimatedContainerDemo extends StatefulWidget {
  const AnimatedContainerDemo({super.key});

  @override
  State<AnimatedContainerDemo> createState() => _AnimatedContainerDemoState();
}

class _AnimatedContainerDemoState extends State<AnimatedContainerDemo> {
  final List<String> _logs = [];
  double _width = 150;
  double _height = 150;
  Color _color = Colors.deepPurple;
  double _borderRadius = 8;
  int _colorIndex = 0;

  final List<Color> _colors = [
    Colors.deepPurple,
    Colors.teal,
    Colors.orange,
    Colors.pink,
    Colors.indigo,
    Colors.green,
  ];

  String _timestamp() {
    final now = TimeOfDay.now();
    final h = now.hour.toString().padLeft(2, '0');
    final m = now.minute.toString().padLeft(2, '0');
    final s = DateTime.now().second.toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  void _randomize() {
    setState(() {
      _width = 100 + ((_width - 50) % 150) + 50;
      if (_width > 250) _width = 100;
      _height = 100 + ((_height - 50) % 150) + 50;
      if (_height > 250) _height = 100;
      _colorIndex = (_colorIndex + 1) % _colors.length;
      _color = _colors[_colorIndex];
      _borderRadius = _borderRadius >= 75 ? 0 : _borderRadius + 25;
      _logs.add(
        '[${_timestamp()}] AnimatedContainer changed — setState() triggered — '
        'size: ${_width.toInt()}x${_height.toInt()}, radius: ${_borderRadius.toInt()}',
      );
    });
  }

  static const String _sourceCode = '''
AnimatedContainer(
  duration: Duration(milliseconds: 500),
  curve: Curves.easeInOut,
  width: _width,
  height: _height,
  decoration: BoxDecoration(
    color: _color,
    borderRadius:
        BorderRadius.circular(_borderRadius),
  ),
  child: Center(
    child: Text('Tap to Animate',
        style: TextStyle(color: Colors.white)),
  ),
)

// Change _width, _height, _color,
// _borderRadius with setState() and
// the animation happens automatically.''';

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'AnimatedContainer Demo',
      widgetName: 'AnimatedContainer',
      widgetType: 'StatefulWidget',
      bankingUseCase:
          'Used for animated balance displays, expanding card details, and smooth UI transitions in a banking app.',
      sourceCode: _sourceCode,
      logs: _logs,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: _randomize,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              width: _width,
              height: _height,
              decoration: BoxDecoration(
                color: _color,
                borderRadius: BorderRadius.circular(_borderRadius),
                boxShadow: [
                  BoxShadow(
                    color: _color.withValues(alpha: 0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  'Tap me!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Size: ${_width.toInt()} × ${_height.toInt()}  •  Radius: ${_borderRadius.toInt()}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: _randomize,
            icon: const Icon(Icons.auto_awesome),
            label: const Text('Animate'),
          ),
        ],
      ),
    );
  }
}
