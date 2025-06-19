import 'package:fireabse/design/ui/sample.dart';
import 'package:fireabse/design/ui/sample2.dart';
import 'package:fireabse/firebase_data/wrapper.dart';
import 'package:fireabse/ui/ui_data.dart';
import 'package:flutter/material.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Sample2(),
    );
  }
}
