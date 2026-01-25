import 'package:flutter/material.dart';

class MySegmentedButtons extends StatefulWidget {
  @override
  _MySegmentedButtonsState createState() => _MySegmentedButtonsState();
}

class _MySegmentedButtonsState extends State<MySegmentedButtons> {
  int selected = 0;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<int>(
      segments: const <ButtonSegment<int>>[
        ButtonSegment(
          value: 0,
          label: Text('Option 1'),
        ),
        ButtonSegment(value: 1, label: Text('Option 2')),
      ],
      selected: {selected},
      onSelectionChanged: (newValue) {
        setState(() {
          selected = newValue.first;
        });
      },
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.blue;
          }
          return Colors.grey[300]; 
        }),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? Colors.white
              : Colors.black;
        }),
        side: WidgetStateProperty.all(const BorderSide(color: Colors.grey)),
      ),
    );
  }
}
