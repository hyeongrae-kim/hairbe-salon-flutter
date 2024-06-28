import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/repository/view_repository_impl.dart';
import 'package:hbsalon/domain/repository/view_repository.dart';
import 'package:hbsalon/domain/model/select_style_image.dart';

final selectStyleStateProvider = AsyncNotifierProvider<SelectStyleStateNotifier, List<SelectStyleImage>>(SelectStyleStateNotifier.new);

class SelectStyleStateNotifier extends AsyncNotifier<List<SelectStyleImage>> {
  @override
  FutureOr<List<SelectStyleImage>> build() async {
    return await fetchData();
  }

  Future<List<SelectStyleImage>> fetchData() async {
    final ViewRepository viewRepository = ref.read(viewRepositoryProvider);

    return [
      SelectStyleImage(styleName: '', styleInfo: '', styleImageUrl: ''),
    ];
  }

  void selectStyle(){

  }
}