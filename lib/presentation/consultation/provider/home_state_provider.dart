import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/repository/view_repository_impl.dart';
import 'package:hbsalon/domain/repository/view_repository.dart';
import 'package:hbsalon/presentation/consultation/provider/home_body_provider.dart';
import 'package:hbsalon/presentation/consultation/provider/home_state.dart';

final homeStateProvider = AsyncNotifierProvider<HomeStateNotifier, HomeState>(HomeStateNotifier.new);

class HomeStateNotifier extends AsyncNotifier<HomeState> {
  @override
  FutureOr<HomeState> build() async {
    final resp = await fetchData();
    ref.read(homeBodyProvider.notifier).update((state) => List.generate(resp.categories.length, (index) => GlobalKey()));
    return resp;
  }

  Future<void> updateWhenFcmArrive() async {
    state = await AsyncValue.guard(() async {
      return await fetchData();
    });
  }

  Future<void> updateWhenRefresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return await fetchData();
    });
  }

  Future<HomeState> fetchData() async {
    final ViewRepository viewRepository = ref.read(viewRepositoryProvider);
    final resp = await viewRepository.getHomeView();
    return resp;
  }
}
