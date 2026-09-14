import 'dart:async';
import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../../../core/theme/app_theme.dart';

class FocusModeScreen extends StatefulWidget {
  const FocusModeScreen({super.key});

  @override
  State<FocusModeScreen> createState() => _FocusModeScreenState();
}

class _FocusModeScreenState extends State<FocusModeScreen> {
  static const _totalSeconds = 25 * 60; // 25-minute Pomodoro
  int _remaining = _totalSeconds;
  Timer? _timer;
  bool _running = false;

  void _toggle() {
    if (_running) {
      _timer?.cancel();
    } else {
      _timer = Timer.periodic(const Duration(seconds: 1), (t) {
        if (_remaining == 0) {
          t.cancel();
          setState(() => _running = false);
          return;
        }
        setState(() => _remaining--);
      });
    }
    setState(() => _running = !_running);
  }

  String get _clock {
    final m = (_remaining ~/ 60).toString().padLeft(2, '0');
    final s = (_remaining % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Focus Session')),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.heroGradient),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Distractions blocked · Phone on silent', style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 32),
              CircularPercentIndicator(
                radius: 130,
                lineWidth: 14,
                percent: 1 - (_remaining / _totalSeconds),
                circularStrokeCap: CircularStrokeCap.round,
                backgroundColor: Colors.white.withOpacity(0.15),
                progressColor: Colors.white,
                center: Text(_clock, style: const TextStyle(fontSize: 42, fontWeight: FontWeight.w800, color: Colors.white)),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: _toggle,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: AppColors.primary),
                icon: Icon(_running ? Icons.pause_rounded : Icons.play_arrow_rounded),
                label: Text(_running ? 'Pause' : 'Start focusing'),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => setState(() {
                  _timer?.cancel();
                  _running = false;
                  _remaining = _totalSeconds;
                }),
                child: const Text('Reset', style: TextStyle(color: Colors.white70)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
