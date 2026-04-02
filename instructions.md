--- START OF PROMPT ---

Build me a Flutter app called Widget Explorer. It is an interactive
learning tool that teaches Flutter widgets by letting the user
interact with them directly inside the app.

LAYOUT: Each demo screen is split into two halves.
Top half: the live interactive widget.
Bottom half: two tabs — Code tab shows the Dart source code
that produced the widget, Log tab shows a timestamped list
of every interaction that has happened.

HOME SCREEN: A categorised list grouping widgets into sections:
Buttons, Input, Layout, Navigation, Feedback, Images, Animation.
Each section expands to show individual widget demos.
Use ExpansionTile for each section.

START WITH THESE WIDGETS IN THIS ORDER:
1. ElevatedButton
2. TextField
3. Switch
4. Slider
5. Checkbox
6. Card
7. ListView
8. AlertDialog
9. SnackBar
10. BottomSheet

FOR EACH WIDGET DEMO:
- Show the widget live and fully interactive in the top half
- Code tab shows the exact Dart code that created that widget
  Use a dark background panel with monospace font
- Log tab shows timestamped entries like:
  [14:23:01] ElevatedButton pressed — onPressed() called — setState() triggered
- Add a small info card below the widget showing:
  Widget name, widget type (StatelessWidget/StatefulWidget),
  and one sentence on where this widget appears in a banking app

TECHNICAL REQUIREMENTS:
- Flutter 3.x, Material 3, no external packages
- StatefulWidget for all interactive demos
- setState() for state management
- Folder structure: lib/screens/, lib/widgets/, lib/data/
- Each widget demo in its own file under lib/screens/
- Use Navigator.push for navigation between home and demo screens

Build the home screen and the first 3 widget demos
(ElevatedButton, TextField, Switch) first so I can test
before continuing. After I confirm they work, continue
with the remaining 7 widgets one at a time.

--- END OF PROMPT ---
