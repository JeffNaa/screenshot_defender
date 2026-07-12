import 'package:flutter/material.dart';

import 'package:screenshot_defender/screenshot_defender.dart';

void main() {     
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final ScreenshotDefender screenshotDefender = ScreenshotDefender();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Plugin Screenshot Defender example app'),
        ),
        body: Center(
          child: Column(
            children: [
              ElevatedButton(
                child: const Text('Screenshot Defender'),
                onPressed: () async {
                  screenshotDefender.block();
                },
              ),
              ElevatedButton(
                child: const Text('UnBlock Screenshot'),
                onPressed: () async {
                  screenshotDefender.unblock();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
