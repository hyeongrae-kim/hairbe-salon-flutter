import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/domain/entity/hair_style.dart';
import 'package:hbsalon/domain/usecase/register_customer_usecase.dart';
import 'package:hbsalon/presentation/onboarding/provider/customer_selection_state.dart';
import 'package:hbsalon/utils/image_utils.dart';

final customerViewModelProvider = NotifierProvider<CustomerViewModelNotifier, CustomerSelectionState>(CustomerViewModelNotifier.new);

class CustomerViewModelNotifier extends Notifier<CustomerSelectionState> {
  @override
  CustomerSelectionState build() {
    return CustomerSelectionState(styleImages: [], userPhoto: null);
  }

  void selectStyle(HairStyle hairStyle){

  }

  void unSelectStyle(){

  }

  Future<void> addUserPhoto(Uint8List imgData, bool selfie) async {
    if(selfie){
      imgData = await ImageUtils.flipImage(data: imgData);
    } else {
      imgData = await ImageUtils.fixRotatedImage(data: imgData);
    }
    state = state.copyWith(userPhoto: imgData);
    registerCustomer();
  }

  void registerCustomer() async {
    RegisterCustomerUseCase registerCustomerUseCase = ref.read(registerCustomerUseCaseProvider);
    final int customerId = await registerCustomerUseCase(imageData: state.userPhoto!, selectedStyle: state.styleImages.map((e) => e.id).toList());
  }
}