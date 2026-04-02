import 'package:flutter/material.dart';
import '../screens/elevated_button_demo.dart';
import '../screens/text_field_demo.dart';
import '../screens/switch_demo.dart';
import '../screens/slider_demo.dart';
import '../screens/checkbox_demo.dart';
import '../screens/card_demo.dart';
import '../screens/list_view_demo.dart';
import '../screens/alert_dialog_demo.dart';
import '../screens/snack_bar_demo.dart';
import '../screens/bottom_sheet_demo.dart';
import '../screens/image_demo.dart';
import '../screens/animated_container_demo.dart';

class _DemoEntry {
  final String name;
  final IconData icon;
  final Widget Function() builder;

  const _DemoEntry({
    required this.name,
    required this.icon,
    required this.builder,
  });
}

class _Category {
  final String name;
  final IconData icon;
  final List<_DemoEntry> demos;

  const _Category({
    required this.name,
    required this.icon,
    required this.demos,
  });
}

final List<_Category> _categories = [
  _Category(
    name: 'Buttons',
    icon: Icons.smart_button,
    demos: [
      _DemoEntry(
        name: 'ElevatedButton',
        icon: Icons.crop_square,
        builder: () => const ElevatedButtonDemo(),
      ),
    ],
  ),
  _Category(
    name: 'Input',
    icon: Icons.input,
    demos: [
      _DemoEntry(
        name: 'TextField',
        icon: Icons.text_fields,
        builder: () => const TextFieldDemo(),
      ),
      _DemoEntry(
        name: 'Switch',
        icon: Icons.toggle_on,
        builder: () => const SwitchDemo(),
      ),
      _DemoEntry(
        name: 'Slider',
        icon: Icons.linear_scale,
        builder: () => const SliderDemo(),
      ),
      _DemoEntry(
        name: 'Checkbox',
        icon: Icons.check_box,
        builder: () => const CheckboxDemo(),
      ),
    ],
  ),
  _Category(
    name: 'Layout',
    icon: Icons.dashboard,
    demos: [
      _DemoEntry(
        name: 'Card',
        icon: Icons.credit_card,
        builder: () => const CardDemo(),
      ),
      _DemoEntry(
        name: 'ListView',
        icon: Icons.view_list,
        builder: () => const ListViewDemo(),
      ),
    ],
  ),
  _Category(
    name: 'Navigation',
    icon: Icons.navigation,
    demos: [
      _DemoEntry(
        name: 'BottomSheet',
        icon: Icons.vertical_align_bottom,
        builder: () => const BottomSheetDemo(),
      ),
    ],
  ),
  _Category(
    name: 'Feedback',
    icon: Icons.feedback,
    demos: [
      _DemoEntry(
        name: 'AlertDialog',
        icon: Icons.warning_amber,
        builder: () => const AlertDialogDemo(),
      ),
      _DemoEntry(
        name: 'SnackBar',
        icon: Icons.info_outline,
        builder: () => const SnackBarDemo(),
      ),
    ],
  ),
  _Category(
    name: 'Images',
    icon: Icons.image,
    demos: [
      _DemoEntry(
        name: 'Image / FlutterLogo',
        icon: Icons.photo,
        builder: () => const ImageDemo(),
      ),
    ],
  ),
  _Category(
    name: 'Animation',
    icon: Icons.animation,
    demos: [
      _DemoEntry(
        name: 'AnimatedContainer',
        icon: Icons.auto_awesome,
        builder: () => const AnimatedContainerDemo(),
      ),
    ],
  ),
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget Explorer'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          return ExpansionTile(
            leading: Icon(category.icon),
            title: Text(
              category.name,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            children: category.demos.isEmpty
                ? [
                    const ListTile(
                      title: Text(
                        'Coming soon...',
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ]
                : category.demos.map((demo) {
                    return ListTile(
                      leading: Icon(demo.icon),
                      title: Text(demo.name),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => demo.builder(),
                          ),
                        );
                      },
                    );
                  }).toList(),
          );
        },
      ),
    );
  }
}
