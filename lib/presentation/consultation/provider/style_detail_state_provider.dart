import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/repository/view_repository_impl.dart';
import 'package:hbsalon/presentation/consultation/provider/style_detail_state.dart';

final styleDetailStateProvider = AutoDisposeAsyncNotifierProviderFamily<StyleDetailStateNotifier, StyleDetailState, int>(StyleDetailStateNotifier.new);

class StyleDetailStateNotifier extends AutoDisposeFamilyAsyncNotifier<StyleDetailState, int> {
  @override
  FutureOr<StyleDetailState> build(int arg) async {
    return await fetchData(arg);
  }

  Future<StyleDetailState> fetchData(int id) async {
    final viewRepository = ref.read(viewRepositoryProvider);
    final resp = await viewRepository.getStyleDetailView(id);
    return resp;
  }

  Future<void> updatePateWhenFcmArrive(int id) async {
    state = await AsyncValue.guard(() async {
      return await fetchData(id);
    });
  }

  Future<void> requestAdditionalPhotos(int id) async {
    try{
      final viewRepository = ref.read(viewRepositoryProvider);
      await viewRepository.getAdditionalImages(id);
    } catch (e){
      print(e);
      throw Exception('failed to request images');
    }
  }
}