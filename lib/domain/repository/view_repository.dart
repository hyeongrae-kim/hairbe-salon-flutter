import 'package:hbsalon/presentation/consultation/provider/home_state.dart';
import 'package:hbsalon/presentation/consultation/provider/recommendation_style_state.dart';
import 'package:hbsalon/presentation/consultation/provider/style_detail_state.dart';
import 'package:hbsalon/presentation/onboarding/gender.dart';
import 'package:hbsalon/presentation/onboarding/provider/landing_state.dart';
import 'package:hbsalon/presentation/onboarding/provider/select_style_state.dart';

abstract interface class ViewRepository {
  Future<LandingState> getLadingView();
  Future<SelectStyleState> getStyleSelectImages(Gender gender);
  Future<HomeState> getConsultationHomeView();
  Future<RecommendationStyleState> getRecommendationStyleView();
  Future<StyleDetailState> getStyleDetailView(int hairStyleId);
  Future<void> getAdditionalImages(int hairStyleId);
  Future<HomeState> getMagazineHomeView(Gender gender);
}