
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/repository/view_repository_impl.dart';
import 'package:hbsalon/presentation/consultation/provider/style_detail_state.dart';

final styleDetailStateProvider = AsyncNotifierProvider<StyleDetailStateNotifier, StyleDetailState>(StyleDetailStateNotifier.new);

class StyleDetailStateNotifier extends AsyncNotifier<StyleDetailState> {
  @override
  FutureOr<StyleDetailState> build() async {
    return await fetchData();
  }

  Future<StyleDetailState> fetchData() async {
    final viewRepository = ref.read(viewRepositoryProvider);
    final resp = await viewRepository.getStyleDetailView(1, 1);
    return resp;
  }
}