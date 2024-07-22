import 'package:flutter/services.dart';

class ScreenRecorder {
  static const MethodChannel _channel = MethodChannel('screen_recorder');

  Future<void> startRecording() async {
    try {
      await _channel.invokeMethod('startRecording');
    } on PlatformException catch (e) {
      print("Failed to start recording: ${e.message}");
    }
  }

  Future<void> stopRecording() async {
    try {
      await _channel.invokeMethod('stopRecording');
    } on PlatformException catch (e) {
      print("Failed to stop recording: ${e.message}");
    }
  }
}