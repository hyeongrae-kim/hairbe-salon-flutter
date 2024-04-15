import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/presentation/home/gender.dart';

final homeGenderStateProvider = StateProvider<Gender>((ref) => Gender.woman);