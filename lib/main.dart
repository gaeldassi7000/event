import 'dart:async';

import 'package:flutter/cupertino.dart';

void main() {
  runApp(const AsyncMonitorApp());
}

class AsyncMonitorApp extends StatelessWidget {
  const AsyncMonitorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      title: 'AsyncMonitor',
      theme: CupertinoThemeData(brightness: Brightness.light),
      home: AsyncMonitorPage(),
    );
  }
}

class AsyncMonitorPage extends StatefulWidget {
  const AsyncMonitorPage({super.key});

  @override
  State<AsyncMonitorPage> createState() => _AsyncMonitorPageState();
}

class _AsyncMonitorPageState extends State<AsyncMonitorPage> {
  int counter = 0;
  bool timerRunning = false;
  bool loading = false;
  String statusMessage = '';
  Timer? timer;

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void _toggleTimer() {
    setState(() {
      if (timerRunning) {
        timer?.cancel();
        timer = null;
        timerRunning = false;
      } else {
        timerRunning = true;
        timer = Timer.periodic(const Duration(seconds: 1), (timer) {
          setState(() {
            counter++;
          });
        });
      }
    });
  }

  Future<void> simulateNetworkRequest() async {
    setState(() {
      loading = true;
      statusMessage = '';
    });

    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    setState(() {
      loading = false;
      statusMessage = 'Données reçues !';
    });

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    setState(() {
      statusMessage = '';
    });
  }

  void freezeUI() {
    var checksum = 0;
    for (int i = 0; i < 2000000000; i++) {
      checksum += i * i;
    }
    if (checksum == -1) {
      counter = checksum;
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('AsyncMonitor')),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(),
              Text(
                '$counter',
                style: const TextStyle(
                  fontSize: 80,
                  fontWeight: FontWeight.w200,
                  letterSpacing: -2,
                ),
              ),
              const SizedBox(height: 24),
              if (loading) const CupertinoActivityIndicator(radius: 14),
              if (statusMessage.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  statusMessage,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                    color: CupertinoColors.activeGreen.resolveFrom(context),
                  ),
                ),
              ],
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: CupertinoButton.filled(
                  onPressed: _toggleTimer,
                  child: Text(timerRunning ? 'Pause' : 'Démarrer'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: CupertinoButton.filled(
                  onPressed: simulateNetworkRequest,
                  child: const Text('Requête Réseau Simulée'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: CupertinoButton(
                  color: CupertinoColors.destructiveRed,
                  onPressed: freezeUI,
                  child: const Text(
                    'Bug Volontaire',
                    style: TextStyle(color: Color(0xFFFFFFFF)),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
