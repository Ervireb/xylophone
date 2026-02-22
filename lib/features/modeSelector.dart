import 'package:flutter/material.dart';

class ModeSelector extends StatelessWidget {
  final List<String> modes;
  final List<bool> selectedModes;
  final Function(int) onModeChanged;

  const ModeSelector({
    super.key,
    required this.modes,
    required this.selectedModes,
    required this.onModeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ToggleButtons(
        onPressed: onModeChanged,
        selectedBorderColor: Colors.pinkAccent,
        selectedColor: Colors.pinkAccent,
        color: Colors.grey[700],
        borderWidth: 2.0,
        borderColor: Colors.grey[700],
        borderRadius: const BorderRadius.all(Radius.circular(18)),
        constraints: const BoxConstraints(minHeight: 40, minWidth: 80),
        isSelected: selectedModes,
        children: modes
            .map(
              (mode) => Text(
                mode.toUpperCase(),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            )
            .toList(),
      ),
    );
  }
}
