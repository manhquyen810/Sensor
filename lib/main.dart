import 'package:flutter/material.dart';

import 'screens/explorer_tool.dart';
import 'screens/light_meter.dart';
import 'screens/motion_tracker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sensors Lab',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomeMenuPage(),
    );
  }
}

class HomeMenuPage extends StatelessWidget {
  const HomeMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chương 20 - Sensors')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.vibration),
            title: const Text('20.4 - Motion Tracker (Shake Count)'),
            subtitle: const Text('UserAccelerometer + peak detection'),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const MotionTracker()),
              );
            },
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.explore),
            title: const Text('20.5 - Explorer Tool (GPS + La bàn)'),
            subtitle: const Text('Geolocator + Magnetometer'),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ExplorerTool()),
              );
            },
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.lightbulb),
            title: const Text('20.6 - Light Meter (Lux)'),
            subtitle: const Text('Ambient light sensor'),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const LightMeter()),
              );
            },
          ),
        ],
      ),
    );
  }
}
