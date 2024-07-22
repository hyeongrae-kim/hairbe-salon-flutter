import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/repository/view_repository_impl.dart';
import 'package:hbsalon/domain/repository/view_repository.dart';
import 'package:hbsalon/presentation/onboarding/gender.dart';
import 'package:hbsalon/presentation/onboarding/provider/select_style_state.dart';

final selectStyleStateProvider = AutoDisposeAsyncNotifierProviderFamily<SelectStyleStateNotifier, SelectStyleState, Gender>(SelectStyleStateNotifier.new);

class SelectStyleStateNotifier extends AutoDisposeFamilyAsyncNotifier<SelectStyleState, Gender> {
  @override
  FutureOr<SelectStyleState> build(Gender arg) async {
    return await fetchData(arg);
  }

  Future<SelectStyleState> fetchData(Gender gender) async {
    final ViewRepository viewRepository = ref.read(viewRepositoryProvider);
    final state = await viewRepository.getStyleSelectImages(gender);
    return state;
  }
}