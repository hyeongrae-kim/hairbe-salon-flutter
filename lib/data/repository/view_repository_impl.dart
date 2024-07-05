import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/datasource/consultation_remote_datasource.dart';
import 'package:hbsalon/data/datasource/customer/customer_local_datasource.dart';
import 'package:hbsalon/data/datasource/device/device_info_local_datasource.dart';
import 'package:hbsalon/data/datasource/register_remote_datasource.dart';
import 'package:hbsalon/data/dto/register/landing_view_dto.dart';
import 'package:hbsalon/domain/entity/hair_style.dart';
import 'package:hbsalon/domain/entity/hair_style_category.dart';
import 'package:hbsalon/domain/entity/salon.dart';
import 'package:hbsalon/domain/repository/view_repository.dart';
import 'package:hbsalon/presentation/consultation/provider/home_state.dart';
import 'package:hbsalon/presentation/consultation/provider/recommendation_style_state.dart';
import 'package:hbsalon/presentation/consultation/provider/style_detail_state.dart';
import 'package:hbsalon/presentation/onboarding/provider/landing_state.dart';

final viewRepositoryProvider = Provider<ViewRepository>((ref) {
  ConsultationRemoteDataSource consultationRemoteDataSource = ref.watch(consultationRemoteDataSourceProvider);
  RegisterRemoteDataSource registerRemoteDataSource = ref.watch(registerRemoteDataSourceProvider);
  DeviceInfoLocalDataSource deviceInfoLocalDataSource = ref.watch(deviceInfoLocalDataSourceProvider);
  CustomerLocalDataSource customerLocalDataSource = ref.watch(customerLocalDataSourceProvider);

  return ViewRepositoryImpl._(
    consultationRemoteDataSource,
    registerRemoteDataSource,
    deviceInfoLocalDataSource,
    customerLocalDataSource,
  );
});

class ViewRepositoryImpl implements ViewRepository {
  final ConsultationRemoteDataSource consultationRemoteDataSource;
  final RegisterRemoteDataSource registerRemoteDataSource;
  final DeviceInfoLocalDataSource deviceInfoLocalDataSource;
  final CustomerLocalDataSource customerLocalDataSource;

  ViewRepositoryImpl._(
    this.consultationRemoteDataSource,
    this.registerRemoteDataSource,
    this.deviceInfoLocalDataSource,
    this.customerLocalDataSource,
  );

  @override
  Future<LandingState> getLadingView() async {
    int? deviceId = deviceInfoLocalDataSource.getDeviceId();
    if (deviceId == null) throw Exception('local id error');

    final LandingViewDto resp = await registerRemoteDataSource.getLandingViewData(deviceId);

    return LandingState(
      backgroundImageUrl: resp.backgroundImageUrl,
      logoImageUrl: resp.salonLogoImageUrl,
      description: resp.description,
    );
  }

  @override
  Future<List<HairStyle>> getStyleSelectImages() async {
    int? deviceId = deviceInfoLocalDataSource.getDeviceId();
    if (deviceId == null) throw Exception('local id error');

    final resp = await registerRemoteDataSource.getStylePickViewDto(deviceId);

    List<HairStyle> result = [];
    for (final imageDto in resp.styleList) {
      result.add(HairStyle(id: imageDto.hairStyleId, styleName: imageDto.styleName, imageUrlList: [imageDto.thumbnailUrl]));
    }
    return result;
  }

  @override
  Future<HomeState> getHomeView() async {
    int? customerId = customerLocalDataSource.getCustomerId();
    if(customerId==null) throw Exception('cant find customer id');

    final resp = await consultationRemoteDataSource.getHomeViewData(customerId);
    final Salon salon = Salon(
      salonName: resp.defaultData.salonInfo.salonName,
      designerName: resp.defaultData.salonInfo.designerName,
      description: resp.defaultData.salonInfo.description,
    );

    final List<HairStyleCategory> styles = resp.defaultData.styles
        .map((e) => HairStyleCategory(
            category: e.category,
            styleList: e.styleList
                .map((style) => HairStyle(id: style.hairStyleId, styleName: style.styleName, imageUrlList: [style.thumbnailUrl]))
                .toList()))
        .toList();

    final List<String> customerImages = resp.customerImages.map((e) => e.imageUrl).toList();

    return HomeState(salon: salon, styles: styles, customerImages: customerImages);
  }

  @override
  Future<RecommendationStyleState> getRecommendationStyleView() async {
    int? customerId = customerLocalDataSource.getCustomerId();
    if(customerId==null) throw Exception('cant find customer id');

    final resp = await consultationRemoteDataSource.getAiRecommendationData(customerId);

    return RecommendationStyleState(
        recommendationStyles: resp
            .map((e) => HairStyle(id: e.hairStyleId, styleName: e.styleName, imageUrlList: e.imageDataList.map((data) => data.imageUrl).toList()))
            .toList());
  }

  @override
  Future<StyleDetailState> getStyleDetailView(int hairStyleId) async {
    int? customerId = customerLocalDataSource.getCustomerId();
    if(customerId==null) throw Exception('cant find customer id');

    final resp = await consultationRemoteDataSource.getStyleViewData(customerId, hairStyleId);

    return StyleDetailState(
      salonImages: resp.defaultImages.salonImages.map((e) => e.imageUrl).toList(),
      designerImages: resp.defaultImages.designerImages.map((e) => e.imageUrl).toList(),
      customerImages: resp.customerImages.map((e) => e.imageUrl).toList(),
    );
  }
}
