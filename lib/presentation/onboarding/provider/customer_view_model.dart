import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/repository/customer_repository_impl.dart';
import 'package:hbsalon/domain/entity/hair_style.dart';
import 'package:hbsalon/domain/usecase/register_customer_usecase.dart';
import 'package:hbsalon/presentation/onboarding/gender.dart';
import 'package:hbsalon/presentation/onboarding/provider/customer_selection_state.dart';

final customerViewModelProvider = NotifierProvider<CustomerViewModelNotifier, CustomerSelectionState>(CustomerViewModelNotifier.new);

class CustomerViewModelNotifier extends Notifier<CustomerSelectionState> {
  @override
  CustomerSelectionState build() {
    return CustomerSelectionState(styleImages: []);
  }

  void selectStyle(HairStyle hairStyle) {
    if (state.styleImages.contains(hairStyle)) {
      final List<HairStyle> newStyleImages = List.from(state.styleImages);
      state = state.copyWith(styleImages: newStyleImages.where((element) => element.id != hairStyle.id).toList());
    } else {
      if (state.styleImages.length < 2) {
        final List<HairStyle> newStyleImages = List.from(state.styleImages);
        newStyleImages.add(hairStyle);
        state = state.copyWith(styleImages: newStyleImages);
      }
    }
  }

  bool checkSelected(HairStyle hairStyle) {
    return state.styleImages.contains(hairStyle);
  }

  void addUserPhoto(File imgFile, bool selfie) {
    state = state.copyWith(customerPhoto: imgFile, selfie: selfie);
  }

  Future<int> registerCustomer() async {
    RegisterCustomerUseCase registerCustomerUseCase = ref.read(registerCustomerUseCaseProvider);

    if (state.customerPhoto != null && state.gender != null && state.selfie != null) {
      final int eta = await registerCustomerUseCase(
        imgFile: state.customerPhoto!,
        selectedStyle: state.styleImages.map((e) => e.id).toList(),
        gender: state.gender!,
        selfie: state.selfie!,
      );
      return eta;
    } else {
      return 0;
    }
  }

  Future<void> registerPreferredStyle() async {
    final repo = ref.read(customerRepositoryProvider);
    await repo.registerPreferredStyle(state.styleImages.map((e) => e.id).toList());
  }

  void selectGender(Gender gender) {
    state = state.copyWith(gender: gender);
  }

  void resetCustomerInfo(){
    state = CustomerSelectionState(styleImages: []);
  }
}
