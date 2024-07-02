import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'gender.dart';

final genderStateProvider = StateProvider<Gender>((ref) => Gender.woman);