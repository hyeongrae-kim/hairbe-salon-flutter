import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/datasource/consultation_remote_datasource.dart';
import 'package:hbsalon/data/datasource/customer/customer_local_datasource.dart';
import 'package:hbsalon/data/datasource/device/device_info_local_datasource.dart';
import 'package:hbsalon/data/datasource/magazine_remote_datasource.dart';
import 'package:hbsalon/data/datasource/register_remote_datasource.dart';
import 'package:hbsalon/data/dto/consultation/request_style_image_request.dart';
import 'package:hbsalon/data/dto/register/hair_style_pick_dto.dart';
import 'package:hbsalon/data/dto/register/landing_view_dto.dart';
import 'package:hbsalon/domain/entity/hair_style.dart';
import 'package:hbsalon/domain/entity/hair_style_category.dart';
import 'package:hbsalon/domain/entity/salon.dart';
import 'package:hbsalon/domain/repository/view_repository.dart';
import 'package:hbsalon/presentation/consultation/provider/designer_image.dart';
import 'package:hbsalon/presentation/consultation/provider/home_state.dart';
import 'package:hbsalon/presentation/consultation/provider/recommendation_style_state.dart';
import 'package:hbsalon/presentation/consultation/provider/style_detail_state.dart';
import 'package:hbsalon/presentation/onboarding/gender.dart';
import 'package:hbsalon/presentation/onboarding/provider/landing_state.dart';
import 'package:hbsalon/presentation/onboarding/provider/select_style_state.dart';

final viewRepositoryProvider = Provider<ViewRepository>((ref) {
  ConsultationRemoteDataSource consultationRemoteDataSource = ref.watch(consultationRemoteDataSourceProvider);
  RegisterRemoteDataSource registerRemoteDataSource = ref.watch(registerRemoteDataSourceProvider);
  DeviceInfoLocalDataSource deviceInfoLocalDataSource = ref.watch(deviceInfoLocalDataSourceProvider);
  CustomerLocalDataSource customerLocalDataSource = ref.watch(customerLocalDataSourceProvider);
  MagazineRemoteDataSource magazineRemoteDataSource = ref.watch(magazineRemoteDataSourceProvider);

  return ViewRepositoryImpl._(
    consultationRemoteDataSource,
    magazineRemoteDataSource,
    registerRemoteDataSource,
    deviceInfoLocalDataSource,
    customerLocalDataSource,
  );
});

class ViewRepositoryImpl implements ViewRepository {
  final ConsultationRemoteDataSource consultationRemoteDataSource;
  final MagazineRemoteDataSource magazineRemoteDataSource;
  final RegisterRemoteDataSource registerRemoteDataSource;
  final DeviceInfoLocalDataSource deviceInfoLocalDataSource;
  final CustomerLocalDataSource customerLocalDataSource;

  ViewRepositoryImpl._(
    this.consultationRemoteDataSource,
    this.magazineRemoteDataSource,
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
      name: resp.salonName,
    );
  }

  @override
  Future<SelectStyleState> getStyleSelectImages(Gender gender) async {
    try {
      int? deviceId = deviceInfoLocalDataSource.getDeviceId();
      if (deviceId == null) throw Exception('local id error');

      final resp = await registerRemoteDataSource.getStylePickViewDto(deviceId, gender.en);

      List<String> categories = resp.styleList.map((style) => style.category).toSet().toList();
      Map<String, List<HairStylePickDto>> categorizedMap = {};
      for (final category in categories) {
        categorizedMap[category] = resp.styleList.where((element) => element.category == category).toList();
      }
      List<HairStyleCategory> styles = [];
      for (final category in categories) {
        styles.add(HairStyleCategory(
            category: category,
            styleList:
                categorizedMap[category]!.map((e) => HairStyle(id: e.hairStyleId, styleName: e.styleName, imageUrlList: [e.thumbnailUrl])).toList()));
      }

      return SelectStyleState(categories: categories, styles: styles);
    } catch (e) {
      print(e);
      throw Exception(e);
    }
  }

  @override
  Future<HomeState> getConsultationHomeView() async {
    try {
      int? customerId = customerLocalDataSource.getCustomerId();
      if (customerId == null) throw Exception('cant find customer id');

      final resp = await consultationRemoteDataSource.getHomeViewData(customerId);
      final Salon salon = Salon(
        salonName: resp.defaultData.salonInfo.salonName,
        backgroundImageUrl: resp.defaultData.salonInfo.backgroundImageUrl,
        designerName: resp.defaultData.salonInfo.designerName,
        description: resp.defaultData.salonInfo.description,
      );
      final List<String> categories = resp.defaultData.stylesByCategory.categoryList;
      final List<HairStyleCategory> styles = categories
          .map((category) => HairStyleCategory(
                category: category,
                styleList: resp.defaultData.stylesByCategory.styleList
                    .where((element) => element.category == category)
                    .toList()
                    .map((e) => HairStyle(id: e.hairStyleId, styleName: e.styleName, imageUrlList: e.imageList.map((e) => e.imageUrl).toList()))
                    .toList(),
              ))
          .toList();

      return HomeState(
        salon: salon,
        styles: styles,
        categories: categories,
      );
    } catch (e) {
      print(e);
      throw Exception(e);
    }
  }

  @override
  Future<RecommendationStyleState> getRecommendationStyleView() async {
    try {
      int? customerId = customerLocalDataSource.getCustomerId();
      if (customerId == null) throw Exception('cant find customer id');

      final resp = await consultationRemoteDataSource.getAiRecommendationData(customerId);

      return RecommendationStyleState(
          recommendationStyles: resp.recommendationDataList
              .map((e) => HairStyle(id: e.hairStyleId, styleName: e.styleName, imageUrlList: e.imageDataList.map((data) => data.imageUrl).toList()))
              .toList());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<StyleDetailState> getStyleDetailView(int hairStyleId) async {
    int? customerId = customerLocalDataSource.getCustomerId();
    if (customerId == null) throw Exception('cant find customer id');

    final resp = await consultationRemoteDataSource.getStyleViewData(customerId, hairStyleId);

    return StyleDetailState(
      designerImages: resp.defaultImages.designerImages.map((e) => DesignerImage(imageUrl: e.imageUrl, description: e.description)).toList(),
      customerImages: resp.customerImages.map((e) => e.imageUrl).toList(),
    );
  }

  @override
  Future<void> getAdditionalImages(int hairStyleId) async {
    int? customerId = customerLocalDataSource.getCustomerId();
    if (customerId == null) throw Exception('cant find customer id');

    await consultationRemoteDataSource.requestAdditionalImages(
        requestStyleImageRequest: RequestStyleImageRequest(customerId: customerId, hairStyleId: hairStyleId));
  }

  @override
  Future<HomeState> getMagazineHomeView(Gender gender) async {
    int? deviceId = deviceInfoLocalDataSource.getDeviceId();
    if (deviceId == null) throw Exception('cant find customer id');

    final resp = await magazineRemoteDataSource.getMagazineHome(deviceId, gender.en);

    final Salon salon = Salon(
      salonName: resp.defaultData.salonInfo.salonName,
      backgroundImageUrl: resp.defaultData.salonInfo.backgroundImageUrl,
      designerName: resp.defaultData.salonInfo.designerName,
      description: resp.defaultData.salonInfo.description,
    );
    final List<String> categories = resp.defaultData.stylesByCategory.categoryList;
    final List<HairStyleCategory> styles = categories
        .map((category) => HairStyleCategory(
      category: category,
      styleList: resp.defaultData.stylesByCategory.styleList
          .where((element) => element.category == category)
          .toList()
          .map((e) => HairStyle(id: e.hairStyleId, styleName: e.styleName, imageUrlList: e.imageList.map((e) => e.imageUrl).toList()))
          .toList(),
    ))
        .toList();

    return HomeState(
      salon: salon,
      styles: styles,
      categories: categories,
    );
  }
}
