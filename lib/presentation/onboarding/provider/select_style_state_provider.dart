import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/repository/view_repository_impl.dart';
import 'package:hbsalon/domain/entity/hair_style.dart';
import 'package:hbsalon/domain/repository/view_repository.dart';

final selectStyleStateProvider = AsyncNotifierProvider<SelectStyleStateNotifier, List<HairStyle>>(SelectStyleStateNotifier.new);

class SelectStyleStateNotifier extends AsyncNotifier<List<HairStyle>> {
  @override
  FutureOr<List<HairStyle>> build() async {
    return await fetchData();
  }

  Future<List<HairStyle>> fetchData() async {
    final ViewRepository viewRepository = ref.read(viewRepositoryProvider);
    final images = await viewRepository.getStyleSelectImages();
    return images;
  }
}