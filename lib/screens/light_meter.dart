import 'dart:async';

import 'package:flutter/material.dart';
import 'package:light_sensor/light_sensor.dart';

class LightMeter extends StatefulWidget {
  const LightMeter({super.key});

  @override
  State<LightMeter> createState() => _LightMeterState();
}

class _LightMeterState extends State<LightMeter> {
  int _luxValue = 0;
  String? _error;

  StreamSubscription<int>? _subscription;

  @override
  void initState() {
    super.initState();
    _startListening();
  }

  Future<void> _startListening() async {
    try {
      final hasSensor = await LightSensor.hasSensor();
      if (!hasSensor) {
        if (!mounted) return;
        setState(() => _error = 'Thiết bị không có cảm biến ánh sáng!');
        return;
      }

      _subscription = LightSensor.luxStream().listen((lux) {
        if (!mounted) return;
        setState(() {
          _error = null;
          _luxValue = lux;
        });
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = 'Lỗi: $e');
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  String getLightStatus(int lux) {
    if (lux < 10) return 'TỐI OM (Phòng kín)';
    if (lux < 500) return 'SÁNG VỪA (Trong nhà)';
    return 'RẤT SÁNG (Ngoài trời)';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = _luxValue < 50;

    return Scaffold(
      backgroundColor: isDark ? Colors.black87 : Colors.white,
      appBar: AppBar(title: const Text('Light Meter')),
      body: Center(
        child: _error != null
            ? Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  _error!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: isDark ? Colors.white70 : Colors.black87,
                  ),
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.lightbulb,
                    size: 100,
                    color: isDark ? Colors.grey : Colors.orangeAccent,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    '$_luxValue LUX',
                    style: TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  Text(
                    getLightStatus(_luxValue),
                    style: TextStyle(
                      fontSize: 24,
                      color: isDark ? Colors.white70 : Colors.black54,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
      ),
    );
  }
}
