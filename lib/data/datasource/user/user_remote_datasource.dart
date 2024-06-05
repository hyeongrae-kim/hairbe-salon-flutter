// import 'package:dio/dio.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:hbsalon/core/buildconfig/build_config.dart';
// import 'package:hbsalon/core/dio/dio.dart';
// import 'package:hbsalon/data/dto/common/api_response.dart';
// import 'package:retrofit/http.dart';
//
// final userRemoteDatasourceProvider = Provider((ref) {
//   final dio = ref.watch(dioProvider);
//   return UserRemoteDatasource(dio, baseUrl: '${BuildConfig.apiUrl}/user');
// });
//
// @RestApi()
// abstract class UserRemoteDatasource {
//   factory UserRemoteDatasource(Dio dio {String baseUrl}) = _UserRemoteDatasource;
//
//   @POST('/create/anonymous')
//   Future<ApiResponse<String>> getNewUserId(
//   @Body() UserCreateModel userCreateModel,
//   );
//
//   @GET('/{username}/exists')
//   Future<ApiResponse<bool>> getUserExistence(
//   @Path() String username,
//   );
//
// }