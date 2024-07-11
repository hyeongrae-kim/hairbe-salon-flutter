import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/domain/entity/hair_style.dart';
import 'package:hbsalon/domain/usecase/register_customer_usecase.dart';
import 'package:hbsalon/presentation/onboarding/gender.dart';
import 'package:hbsalon/presentation/onboarding/provider/customer_selection_state.dart';
import 'package:hbsalon/utils/image_utils.dart';

final customerViewModelProvider = NotifierProvider<CustomerViewModelNotifier, CustomerSelectionState>(CustomerViewModelNotifier.new);

class CustomerViewModelNotifier extends Notifier<CustomerSelectionState> {
  @override
  CustomerSelectionState build() {
    return CustomerSelectionState(styleImages: []);
  }

  void selectStyle(HairStyle hairStyle){
    if(state.styleImages.contains(hairStyle)) {
      final List<HairStyle> newStyleImages = List.from(state.styleImages);
      state = state.copyWith(styleImages: newStyleImages.where((element) => element.id != hairStyle.id).toList());
    } else{
      if(state.styleImages.length < 3){
        final List<HairStyle> newStyleImages = List.from(state.styleImages);
        newStyleImages.add(hairStyle);
        state = state.copyWith(styleImages: newStyleImages);
      }
    }
  }

  Future<void> addUserPhoto(File imgFile, bool selfie) async {
    if(selfie){
      await ImageUtils.flipImage(imgFile);
    } else {
      await ImageUtils.fixRotatedImage(imgFile);
    }
    state = state.copyWith(customerPhoto: imgFile);
  }

  Future<int> registerCustomer() async {
    RegisterCustomerUseCase registerCustomerUseCase = ref.read(registerCustomerUseCaseProvider);

    if(state.customerPhoto!=null && state.gender!=null){
      final int eta = await registerCustomerUseCase(imgFile: state.customerPhoto!, selectedStyle: state.styleImages.map((e) => e.id).toList(), gender: state.gender!);
      return eta;
    } else{
      return 0;
    }
  }

  void selectGender(Gender gender) {
    state = state.copyWith(gender: gender);
  }
}