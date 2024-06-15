import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/initialize/salon_record_provider.dart';

import '../core/storages/local_storages_provider.dart';

final appStartupProvider = FutureProvider((ref) async {
  await Future.wait([
    /// app local storages
    ref.watch(sharedPreferencesProvider.future),
    ref.watch(appDirProvider.future),
    ref.watch(tempDirProvider.future),
    ref.watch(salonRecordProvider.future),
  ]);
});
