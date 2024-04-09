import 'package:amplitude_flutter/amplitude.dart';
import 'package:hbsalon/env/env.dart';

class AmplitudeUtil {
  static late final Amplitude _amplitude;
  static Future<void> init() async {
    _amplitude = Amplitude.getInstance(instanceName: Env.amplitudeName);
    await _amplitude.init(Env.amplitudeKey);
  }

  AmplitudeUtil._();
}