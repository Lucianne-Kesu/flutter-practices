import 'package:flutter/material.dart';
import 'package:pajela_assignment_3/data/listofsongs.dart';
import 'package:pajela_assignment_3/screens/HomeScreen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(AudioApp());
}

class AudioApp extends StatelessWidget {
  const AudioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<Songs>(create: (_) => Songs()),
        ChangeNotifierProvider<Audio>(create: (context) => Audio()),
      ],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen()),
    );
  }
}
