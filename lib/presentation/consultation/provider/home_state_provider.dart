import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/repository/view_repository_impl.dart';
import 'package:hbsalon/domain/repository/view_repository.dart';
import 'package:hbsalon/presentation/consultation/provider/home_body_provider.dart';
import 'package:hbsalon/presentation/consultation/provider/home_state.dart';
import 'package:hbsalon/presentation/onboarding/provider/customer_view_model.dart';

final homeStateProvider = AutoDisposeAsyncNotifierProviderFamily<HomeStateNotifier, HomeState, String>(HomeStateNotifier.new);

class HomeStateNotifier extends AutoDisposeFamilyAsyncNotifier<HomeState, String> {
  @override
  FutureOr<HomeState> build(String arg) async {
    final resp = await fetchData(arg);
    ref.read(homeBodyProvider.notifier).update((state) => List.generate(resp.categories.length, (index) => GlobalKey()));
    return resp;
  }

  Future<void> updateWhenFcmArrive() async {
    state = await AsyncValue.guard(() async {
      return await fetchData('consulting');
    });
  }

  Future<void> updateWhenRefresh(String type) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return await fetchData(type);
    });
  }

  Future<HomeState> fetchData(String type) async {
    final ViewRepository viewRepository = ref.read(viewRepositoryProvider);
    final customerViewModel = ref.watch(customerViewModelProvider);

    if(type == 'consulting'){
      final resp = await viewRepository.getConsultationHomeView();
      return resp;
    } else {
      final resp = await viewRepository.getMagazineHomeView(customerViewModel.gender!);
      return resp;
    }
  }

  void disposeProvider() async {
    ref.invalidate(homeStateProvider);
    print('invalidate home state provider');
    // ref.invalidateSelf();
    // state = const AsyncLoading();
  }
}
