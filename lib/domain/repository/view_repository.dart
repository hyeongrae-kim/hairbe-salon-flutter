import 'package:hbsalon/domain/entity/hair_style.dart';
import 'package:hbsalon/presentation/consultation/provider/home_state.dart';
import 'package:hbsalon/presentation/consultation/provider/recommendation_style_state.dart';
import 'package:hbsalon/presentation/consultation/provider/style_detail_state.dart';
import 'package:hbsalon/presentation/onboarding/provider/landing_state.dart';

abstract interface class ViewRepository {
  Future<LandingState> getLadingView();
  Future<List<HairStyle>> getStyleSelectImages();
  Future<HomeState> getHomeView(int customerId);
  Future<RecommendationStyleState> getRecommendationStyleView(int customerId);
  Future<StyleDetailState> getStyleDetailView(int customerId, int hairStyleId);
}