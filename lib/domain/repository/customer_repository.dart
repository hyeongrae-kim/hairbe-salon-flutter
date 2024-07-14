import 'package:hbsalon/presentation/onboarding/gender.dart';

abstract interface class CustomerRepository {
  Future<int> registerCustomer(String imageUrl, List<int> selectedStyle, Gender gender);
  Future<void> registerPreferredStyle(List<int> styleIdList);
}