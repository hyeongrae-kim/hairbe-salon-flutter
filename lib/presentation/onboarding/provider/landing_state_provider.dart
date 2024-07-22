import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/repository/view_repository_impl.dart';
import 'package:hbsalon/domain/repository/view_repository.dart';
import 'package:hbsalon/presentation/onboarding/provider/landing_state.dart';

final landingStateProvider = AsyncNotifierProvider<LandingStateNotifier, LandingState>(LandingStateNotifier.new);

class LandingStateNotifier extends AsyncNotifier<LandingState> {
  @override
  FutureOr<LandingState> build() async {
    return await fetchData();
  }

  Future<LandingState> fetchData() async {
    final ViewRepository viewRepository = ref.read(viewRepositoryProvider);
    LandingState landingState = await viewRepository.getLadingView();

    return LandingState(
      backgroundImageUrl: landingState.backgroundImageUrl,
      logoImageUrl: landingState.logoImageUrl,
      description: landingState.description,
      name: landingState.name,
    );
  }

  Future<void> reload() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await fetchData();
    });
  }
}
