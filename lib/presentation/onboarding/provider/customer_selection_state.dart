import 'dart:io';

import 'package:hbsalon/domain/entity/hair_style.dart';
import 'package:hbsalon/presentation/onboarding/gender.dart';

class CustomerSelectionState {
  final List<HairStyle> styleImages;
  final File? customerPhoto;
  final bool? selfie;
  final int? customerId;
  final Gender? gender;

  CustomerSelectionState({
    required this.styleImages,
    this.customerPhoto,
    this.selfie,
    this.customerId,
    this.gender,
  });

  CustomerSelectionState copyWith({
    List<HairStyle>? styleImages,
    File? customerPhoto,
    bool? selfie,
    int? customerId,
    Gender? gender,
  }) {
    return CustomerSelectionState(
      styleImages: styleImages ?? this.styleImages,
      customerPhoto: customerPhoto ?? this.customerPhoto,
      selfie: selfie ?? this.selfie,
      customerId: customerId ?? this.customerId,
      gender: gender ?? this.gender,
    );
  }
}
