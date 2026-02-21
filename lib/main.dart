import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

void main() => runApp(const XylophoneApp());

class XylophoneApp extends StatelessWidget {
  const XylophoneApp({super.key});

  void playSound(int SoundNum) {
    final player = AudioPlayer();
    player.play(AssetSource('note$SoundNum.wav'));
  }

  Expanded buildKey({required int num, required Color color}) {
    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(backgroundColor: color),
        onPressed: () {
          playSound(num);
        },
        child: Text(''),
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
              buildKey(num: 2, color: Colors.green),
              buildKey(num: 1, color: Colors.teal),
              buildKey(num: 2, color: Colors.green),
              buildKey(num: 1, color: Colors.teal),
              buildKey(num: 2, color: Colors.green),
              buildKey(num: 1, color: Colors.teal),
            ],
          ),
        ),
      ),
    );
  }
}
