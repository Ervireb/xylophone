import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

import '../features/modeSelector.dart';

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

  void onModeChanged(int index) {
    setState(() {
      for (int i = 0; i < _selectedModes.length; i++) {
        _selectedModes[i] = i == index;
      }
      currentMode = modes[index];
    });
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
              ModeSelector(
                modes: modes,
                selectedModes: _selectedModes,
                onModeChanged: onModeChanged,
              ),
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
