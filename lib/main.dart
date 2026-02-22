import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

void main() => runApp(const XylophoneApp());

class XylophoneApp extends StatefulWidget {
  const XylophoneApp({super.key});

  @override
  State<XylophoneApp> createState() => _XylophoneAppState();
}

class _XylophoneAppState extends State<XylophoneApp> {
  String currentMode = 'note';
  final List<String> modes = ['note', 'gun', 'laser'];
  final List<bool> _selectedModes = [true, false, false];
  final AudioPlayer player = AudioPlayer();

  void playSound(int soundNum) =>
      player.play(AssetSource('$currentMode$soundNum.wav'));

  Expanded buildKey({required int num, required Color color}) {
    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(backgroundColor: color),
        onPressed: () => playSound(num),
        child: Text(''),
      ),
    );
  }

  Widget aModeSelector() {
    return Center(
      child: ToggleButtons(
        onPressed: (index) {
          setState(() {
            for (int i = 0; i < _selectedModes.length; i++) {
              _selectedModes[i] = i == index;
            }
            currentMode = modes[index];
          });
        },
        selectedBorderColor: Colors.pinkAccent,
        selectedColor: Colors.pinkAccent,
        color: Colors.grey[700],
        borderWidth: 2.0,
        borderColor: Colors.grey[700],
        borderRadius: const BorderRadius.all(Radius.circular(18)),
        constraints: const BoxConstraints(minHeight: 40, minWidth: 80),
        isSelected: _selectedModes,
        children: modes
            .map(
              (mode) => Text(
                mode.toUpperCase(),
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            )
            .toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              aModeSelector(),
              buildKey(num: 1, color: Colors.pinkAccent),
              buildKey(num: 2, color: Colors.amber),
              buildKey(num: 3, color: Colors.yellow),
              buildKey(num: 4, color: Colors.green),
              buildKey(num: 5, color: Colors.teal),
              buildKey(num: 6, color: Colors.cyan),
              buildKey(num: 7, color: Colors.blue),
            ],
          ),
        ),
      ),
    );
  }
}
