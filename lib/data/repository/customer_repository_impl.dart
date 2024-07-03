import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/datasource/device/device_info_local_datasource.dart';
import 'package:hbsalon/data/datasource/register_remote_datasource.dart';
import 'package:hbsalon/data/dto/register/hair_style_id_dto.dart';
import 'package:hbsalon/data/dto/register/register_customer_request.dart';
import 'package:hbsalon/domain/repository/customer_repository.dart';

final customerRepositoryProvider = Provider<CustomerRepository>((ref) {
  final RegisterRemoteDataSource registerRemoteDataSource = ref.read(registerRemoteDataSourceProvider);
  final DeviceInfoLocalDataSource deviceInfoLocalDataSource = ref.read(deviceInfoLocalDataSourceProvider);

  return CustomerRepositoryImpl(registerRemoteDataSource, deviceInfoLocalDataSource);
});

class CustomerRepositoryImpl implements CustomerRepository {
  final RegisterRemoteDataSource registerRemoteDataSource;
  final DeviceInfoLocalDataSource deviceInfoLocalDataSource;

  CustomerRepositoryImpl(this.registerRemoteDataSource, this.deviceInfoLocalDataSource);

  @override
  Future<int> registerCustomer(String imageUrl, List<int> selectedStyle) async {
    int? deviceId = deviceInfoLocalDataSource.getDeviceId();
    if (deviceId == null) throw Exception('local device id error');

    final resp = await registerRemoteDataSource.registerCustomer(
      registerCustomerRequest: RegisterCustomerRequest(
        deviceId: deviceId,
        customerFaceImageUrl: imageUrl,
        preferredStyleList: selectedStyle.map((e) => HairStyleIdDto(hairStyleId: e)).toList(),
      ),
    );

    return resp.customerId;
  }
}
