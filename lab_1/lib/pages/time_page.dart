import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';

class TimePage extends StatefulWidget {
  const TimePage({super.key});

  @override
  State<TimePage> createState() => _TimePageState();
}

class _TimePageState extends State<TimePage> {
  final Stopwatch _stopwatch = Stopwatch();
  Timer? _timer;
  String _formattedTime = "00:00.00";
  final List<String> _laps = [];

  @override
  void initState() {
    super.initState();
    //  Update every 30 milliseconds → super smooth
    _timer = Timer.periodic(const Duration(milliseconds: 30), _updateTime);
  }

  void _updateTime(Timer timer) {
    if (_stopwatch.isRunning) {
      final elapsed = _stopwatch.elapsed;

      final minutes = (elapsed.inMinutes % 60).toString().padLeft(2, '0');
      final seconds = (elapsed.inSeconds % 60).toString().padLeft(2, '0');
      final hundredths = ((elapsed.inMilliseconds % 1000) ~/ 10)
          .toString()
          .padLeft(2, '0');

      setState(() {
        _formattedTime = "$minutes:$seconds.$hundredths";
      });
    }
  }

  void _startStopwatch() => setState(() => _stopwatch.start());
  void _stopStopwatch() => setState(() => _stopwatch.stop());

  void _resetStopwatch() {
    setState(() {
      _stopwatch
        ..stop()
        ..reset();
      _laps.clear();
      _formattedTime = "00:00.00";
    });
  }

  void _recordLap() {
    if (_stopwatch.isRunning) {
      setState(() {
        _laps.insert(0, _formattedTime);
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isRunning = _stopwatch.isRunning;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 125, 55, 107),
      appBar: AppBar(
        title: const Text("Timer"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color.fromARGB(255, 136, 67, 67),
        foregroundColor: const Color.fromARGB(221, 233, 229, 229),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 60),

            // ⏱ Том цаг
            Container(
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 72, 153, 100),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    spreadRadius: 5,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Text(
                _formattedTime,
                style: const TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
            ),
            const SizedBox(height: 40),

            // 🎛️ Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildButton(
                  icon: Icons.refresh,
                  color: const Color(0xFFD32F2F),
                  onPressed: _resetStopwatch,
                ),
                const SizedBox(width: 25),
                _buildButton(
                  icon: isRunning ? Icons.pause : Icons.play_arrow,
                  color: isRunning ? Colors.orange : Colors.green,
                  onPressed: isRunning ? _stopStopwatch : _startStopwatch,
                ),
                const SizedBox(width: 25),
                _buildButton(
                  icon: Icons.flag,
                  color: Colors.blue,
                  onPressed: _recordLap,
                ),
              ],
            ),
            const SizedBox(height: 30),

            // lap
            Expanded(
              child: _laps.isEmpty
                  ? const Center(
                      child: Text(
                        "Lap record одоогоор байхгүй байна",
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _laps.length,
                      itemBuilder: (context, index) {
                        final lapNumber = _laps.length - index;
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.blue.shade100,
                              child: Text(
                                "$lapNumber",
                                style: const TextStyle(color: Colors.black87),
                              ),
                            ),
                            title: Text(
                              "Lap $lapNumber",
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            trailing: Text(
                              _laps[index],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton({
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: 36),
      ),
    );
  }
}
