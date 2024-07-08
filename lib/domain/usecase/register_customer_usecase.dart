import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/repository/customer_repository_impl.dart';
import 'package:hbsalon/data/repository/image_repository_impl.dart';
import 'package:hbsalon/domain/repository/customer_repository.dart';
import 'package:hbsalon/domain/repository/image_repository.dart';
import 'package:hbsalon/presentation/onboarding/gender.dart';

final registerCustomerUseCaseProvider = Provider((ref) {
  CustomerRepository customerRepository = ref.read(customerRepositoryProvider);
  ImageRepository imageRepository = ref.read(imageRepositoryProvider);
  return RegisterCustomerUseCase(customerRepository, imageRepository);
});

class RegisterCustomerUseCase {
  final CustomerRepository customerRepository;
  final ImageRepository imageRepository;

  RegisterCustomerUseCase(this.customerRepository, this.imageRepository);

  Future<int> call({required File imgFile, required List<int> selectedStyle, required Gender gender}) async {
    final imgPath = await imageRepository.saveImage(imgFile.readAsBytesSync());

    final uploadUrl = await imageRepository.getImageUploadUrl();
    await imageRepository.uploadImageToUrl(uploadUrl, File(imgPath));

    return await customerRepository.registerCustomer(uploadUrl, selectedStyle, gender);
  }
}