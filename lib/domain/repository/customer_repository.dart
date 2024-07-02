abstract interface class CustomerRepository {
  Future<int> registerCustomer(String imageUrl, List<int> selectedStyle);
}