import 'package:flutter/material.dart';
import '../widgets/demo_scaffold.dart';

class ImageDemo extends StatefulWidget {
  const ImageDemo({super.key});

  @override
  State<ImageDemo> createState() => _ImageDemoState();
}

class _ImageDemoState extends State<ImageDemo> {
  final List<String> _logs = [];
  double _opacity = 1.0;
  BoxFit _fit = BoxFit.contain;
  final List<BoxFit> _fitOptions = [
    BoxFit.contain,
    BoxFit.cover,
    BoxFit.fill,
    BoxFit.fitWidth,
    BoxFit.fitHeight,
    BoxFit.none,
    BoxFit.scaleDown,
  ];
  int _fitIndex = 0;

  String _timestamp() {
    final now = TimeOfDay.now();
    final h = now.hour.toString().padLeft(2, '0');
    final m = now.minute.toString().padLeft(2, '0');
    final s = DateTime.now().second.toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  void _cycleFit() {
    setState(() {
      _fitIndex = (_fitIndex + 1) % _fitOptions.length;
      _fit = _fitOptions[_fitIndex];
      _logs.add(
        '[${_timestamp()}] BoxFit changed — value: ${_fit.name}',
      );
    });
  }

  static const String _sourceCode = '''
Opacity(
  opacity: _opacity,
  child: Container(
    width: 200,
    height: 200,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey),
      borderRadius: BorderRadius.circular(12),
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: FlutterLogo(
        size: 200,
        style: FlutterLogoStyle.markOnly,
      ),
    ),
  ),
)

// Adjust with:
// Slider for opacity
// Button to cycle BoxFit modes''';

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Image Demo',
      widgetName: 'Image / FlutterLogo',
      widgetType: 'StatelessWidget',
      bankingUseCase:
          'Used for bank logos, profile avatars, card brand icons, and promotional banners in a banking app.',
      sourceCode: _sourceCode,
      logs: _logs,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Opacity(
            opacity: _opacity,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: FittedBox(
                  fit: _fit,
                  child: const FlutterLogo(
                    size: 200,
                    style: FlutterLogoStyle.markOnly,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Opacity: '),
              Slider(
                value: _opacity,
                min: 0.0,
                max: 1.0,
                divisions: 10,
                label: _opacity.toStringAsFixed(1),
                onChanged: (value) {
                  setState(() {
                    _opacity = value;
                    _logs.add(
                      '[${_timestamp()}] Image opacity changed — value: ${value.toStringAsFixed(1)}',
                    );
                  });
                },
              ),
            ],
          ),
          OutlinedButton.icon(
            onPressed: _cycleFit,
            icon: const Icon(Icons.aspect_ratio),
            label: Text('BoxFit: ${_fit.name}'),
          ),
        ],
      ),
    );
  }
}
