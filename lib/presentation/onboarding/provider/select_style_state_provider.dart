import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/repository/view_repository_impl.dart';
import 'package:hbsalon/domain/repository/view_repository.dart';
import 'package:hbsalon/presentation/onboarding/provider/select_style_state.dart';

final selectStyleStateProvider = AsyncNotifierProvider<SelectStyleStateNotifier, SelectStyleState>(SelectStyleStateNotifier.new);

class SelectStyleStateNotifier extends AsyncNotifier<SelectStyleState> {
  @override
  FutureOr<SelectStyleState> build() async {
    return await fetchData();
  }

  Future<SelectStyleState> fetchData() async {
    final ViewRepository viewRepository = ref.read(viewRepositoryProvider);
    final images = await viewRepository.getStyleSelectImages();

    return SelectStyleState(styleImages: images, selectedStyleImages: []);
  }

  void selectStyle(){

  }
}