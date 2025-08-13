import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'record_model.dart';

class StopwatchProvider extends ChangeNotifier {
  late Stopwatch _stopwatch;
  late Timer _timer;
  String elapsedTime = "00:00:00";
  List<Record> records = [];

  StopwatchProvider() {
    _stopwatch = Stopwatch();
    loadRecords();
  }

  void start() {
    if (!_stopwatch.isRunning) {
      _stopwatch.start();
      _timer = Timer.periodic(Duration(seconds: 1), (timer) {
        _updateTime();
      });
    }
  }

  void pause() {
    if (_stopwatch.isRunning) {
      _stopwatch.stop();
      _timer.cancel();
    }
  }

  void reset() {
    _stopwatch.reset();
    elapsedTime = "00:00:00";
    notifyListeners();
  }

  void _updateTime() {
    final duration = _stopwatch.elapsed;
    elapsedTime = _formatDuration(duration);
    notifyListeners();
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$hours:$minutes:$seconds";
  }

  Future<void> saveRecord(String name) async {
    records.add(Record(name: name, time: elapsedTime));
    await _saveToPrefs();
    notifyListeners();
  }

  Future<void> _saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final recordsMap = records.map((e) => e.toMap()).toList();
    prefs.setString('records', jsonEncode(recordsMap));
  }

  Future<void> loadRecords() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('records');
    if (data != null) {
      final List decoded = jsonDecode(data);
      records = decoded.map((e) => Record.fromMap(e)).toList();
    }
    notifyListeners();
  }
}
