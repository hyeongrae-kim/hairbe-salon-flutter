import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/repository/salon_repository_impl.dart';

final salonRecordProvider = FutureProvider<List<int>>((ref) async {
  final salonRepository = ref.read(salonRepositoryProvider);
  final salonList = await salonRepository.getActiveSalonList();
  final List<int> salonIdList = salonList.map((e) => e.id).toList();
  // return [9, 23, 29, 31, 33, 37, 41, 54, 55, 71, 86, 94];
  // return [
  //   127, 128, 129, 130, 131, 132, 133, 134, 135, 137, 138, 139, 140, 141, 142,
  //   145, 146, 147, 148, 149, 151, 152, 153, 154, 155, 156, 157, 158, 159, 161,
  //   162, 163, 164, 166, 168, 169, 171, 173, 175, 177, 178, 182, 184, 186, 187,
  //   188, 189, 192, 193, 195, 198, 199
  // ];
  /// 신촌 미용실 전체
  // return [
  //   127, 128, 129, 130, 131, 132, 133, 134, 135, 137,
  //   138, 139, 140, 141, 142, 145, 146, 147, 148, 149,
  //   151, 152, 153, 154, 155, 156, 157, 158, 159, 161,
  //   162, 163, 164, 166, 168, 169, 171, 173, 175, 177,
  //   178, 182, 184, 186, 187, 188, 189, 192, 193, 195,
  //   198, 199
  // ];
  /// 신촌 미용실 필터링
  // return [
  //   130, 133, 141, 142, 147, 149, 155, 159,
  //   166, 169, 173, 175, 182, 184, 186, 188,
  //   192, 195
  // ];
  return [159, 182];
  return salonIdList;
});