import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/core/storages/local_storages_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final designerLocalDataSourceProvider = Provider((ref) {
  final SharedPreferences sharedPreferences = ref.watch(sharedPreferencesProvider).requireValue;
  return DesignerLocalDataSource(sharedPreferences);
});

class DesignerLocalDataSource {
  final SharedPreferences _sharedPreferences;

  DesignerLocalDataSource(this._sharedPreferences);

  Future<void> setDesignerId(int designerId) async {
    await _sharedPreferences.setInt('designer_id', designerId);
    await _sharedPreferences.reload();
  }

  int? getDesignerId(){
    return _sharedPreferences.getInt('designer_id');
  }
}