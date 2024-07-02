import 'package:hbsalon/domain/repository/customer_repository.dart';

class RegisterCustomerUseCase {
  final CustomerRepository customerRepository;

  RegisterCustomerUseCase(this.customerRepository);

  Future<int> call({required String imageUrl, required List<int> selectedStyle}) async {
    return await customerRepository.registerCustomer(imageUrl, selectedStyle);
  }
}