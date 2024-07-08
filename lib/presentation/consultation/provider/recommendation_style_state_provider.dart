
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/repository/view_repository_impl.dart';
import 'package:hbsalon/domain/entity/hair_style.dart';
import 'package:hbsalon/presentation/consultation/provider/recommendation_style_state.dart';

final recommendationStyleStateProvider = AsyncNotifierProvider<RecommendationStyleStateNotifier, RecommendationStyleState>(RecommendationStyleStateNotifier.new);

class RecommendationStyleStateNotifier extends AsyncNotifier<RecommendationStyleState>{
  @override
  FutureOr<RecommendationStyleState> build() async {
    return await fetchData();
  }

  Future<void> updateWhenFcmArrive() async {
    state = await AsyncValue.guard(() async {
      return await fetchData();
    });
  }

  Future<RecommendationStyleState> fetchData() async {
    final viewRepository = ref.read(viewRepositoryProvider);
    final resp = await viewRepository.getRecommendationStyleView();
    return resp;
  }
}