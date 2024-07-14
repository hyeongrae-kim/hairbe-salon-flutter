import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/datasource/customer/customer_local_datasource.dart';
import 'package:hbsalon/data/datasource/device/device_info_local_datasource.dart';
import 'package:hbsalon/data/datasource/register_remote_datasource.dart';
import 'package:hbsalon/data/dto/consultation/preferred_style_request.dart';
import 'package:hbsalon/data/dto/register/register_customer_request.dart';
import 'package:hbsalon/domain/repository/customer_repository.dart';
import 'package:hbsalon/presentation/onboarding/gender.dart';

final customerRepositoryProvider = Provider<CustomerRepository>((ref) {
  final RegisterRemoteDataSource registerRemoteDataSource = ref.watch(registerRemoteDataSourceProvider);
  final DeviceInfoLocalDataSource deviceInfoLocalDataSource = ref.watch(deviceInfoLocalDataSourceProvider);
  final CustomerLocalDataSource customerLocalDataSource = ref.watch(customerLocalDataSourceProvider);

  return CustomerRepositoryImpl(registerRemoteDataSource, deviceInfoLocalDataSource, customerLocalDataSource);
});

class CustomerRepositoryImpl implements CustomerRepository {
  final RegisterRemoteDataSource registerRemoteDataSource;
  final DeviceInfoLocalDataSource deviceInfoLocalDataSource;
  final CustomerLocalDataSource customerLocalDataSource;

  CustomerRepositoryImpl(this.registerRemoteDataSource, this.deviceInfoLocalDataSource, this.customerLocalDataSource);

  @override
  Future<int> registerCustomer(String imageUrl, List<int> selectedStyle, Gender gender) async {
    int? deviceId = deviceInfoLocalDataSource.getDeviceId();
    if (deviceId == null) throw Exception('local device id error');

    try{
      final resp = await registerRemoteDataSource.registerCustomer(
        registerCustomerRequest: RegisterCustomerRequest(
          deviceId: deviceId,
          customerFaceImageUrl: imageUrl,
          gender: gender.en,
          // preferredStyleList: selectedStyle.map((e) => HairStyleIdDto(hairStyleId: e)).toList(),
          preferredStyleList: [],
        ),
      );

      await customerLocalDataSource.setCustomerId(resp.customerId);
      print('eta: ${resp.eta}');
      print('id: ${resp.customerId}');
      return resp.eta;
    } catch(e){
      print(e);
      throw Exception(e);
    }
  }

  @override
  Future<void> registerPreferredStyle(List<int> styleIdList) async {
    try{
      int? customerId = customerLocalDataSource.getCustomerId();
      if (customerId == null) throw Exception('cant find customer id');
      await registerRemoteDataSource.registerPreferredStyle(preferredStyleRequest: PreferredStyleRequest(customerId: customerId, preferredHairStyleIdList: styleIdList));
    } catch(e){
      print(e);
      throw Exception(e);
    }
  }
}
