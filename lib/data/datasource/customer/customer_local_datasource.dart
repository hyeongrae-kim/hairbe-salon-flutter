import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/core/storages/local_storages_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final customerLocalDataSourceProvider = Provider((ref) {
  final SharedPreferences sharedPreferences = ref.watch(sharedPreferencesProvider).requireValue;
  return CustomerLocalDataSource(sharedPreferences);
});

class CustomerLocalDataSource {
  final SharedPreferences _sharedPreferences;

  CustomerLocalDataSource(this._sharedPreferences);

  Future<void> setCustomerId(int customerId) async {
    await _sharedPreferences.setInt('customer_id', customerId);
    await _sharedPreferences.reload();
  }

  int? getCustomerId(){
    return _sharedPreferences.getInt('customer_id');
  }
}