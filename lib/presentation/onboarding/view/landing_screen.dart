import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/core/notification/notification_service.dart';
import 'package:hbsalon/presentation/error_screen.dart';
import 'package:hbsalon/presentation/onboarding/gender.dart';
import 'package:hbsalon/presentation/onboarding/provider/customer_view_model.dart';
import 'package:hbsalon/presentation/onboarding/provider/landing_state_provider.dart';
import 'package:hbsalon/presentation/onboarding/view/guide_screen.dart';
import 'package:hbsalon/presentation/onboarding/view/master_screen.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/component/hb_responsive_button.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';
import 'package:hbsalon/presentation/ui/size/hb_size.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class LandingScreen extends ConsumerStatefulWidget {
  static String get routeName => '/landing_screen';

  const LandingScreen({super.key});

  @override
  ConsumerState<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends ConsumerState<LandingScreen> {
  void _setPortraitMode() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
  }

  @override
  void initState() {
    super.initState();
    _setPortraitMode();
    WakelockPlus.enable();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(notificationProvider).initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    String backgroundImg = '';
    String logoImg = ' ';
    String description = ' ';
    String salonName = ' ';
    final notification = ref.watch(notificationProvider);
    final landingState = ref.watch(landingStateProvider);

    switch (landingState) {
      case AsyncData(:final value):
        backgroundImg = value.backgroundImageUrl;
        logoImg = value.logoImageUrl;
        description = value.description;
        salonName = value.name;
      case AsyncError():
        return const ErrorScreen();
      case _:
        return const Scaffold(
          appBar: null,
          backgroundColor: Colors.black,
          body: Center(child: CircularProgressIndicator(color: Colors.white)),
        );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: null,
      body: Column(
        children: [
          _backgroundImage(backgroundImg),
          Expanded(child: _salonTitle(description, logoImg, salonName)),
        ],
      ),
    );
  }

  Widget _backgroundImage(String backgroundImageUrl) {
    final screenH = MediaQuery.sizeOf(context).height;

    if (backgroundImageUrl.isEmpty) {
      return Container(height: screenH / 2, color: const Color(0xFFC2BEB6));
    } else {
      return Stack(
        children: [
          CachedNetworkImage(
            imageUrl: backgroundImageUrl.replaceAll('https', 'http'),
            width: double.infinity,
            height: screenH / 2,
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(color: HbColor.skeletonGrey),
            errorWidget: (context, url, error) {
              return Container(color: HbColor.skeletonGrey);
            },
          ),
          Positioned.fill(
              child: Container(
                  decoration: BoxDecoration(
                      gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [
            Colors.white,
            Colors.white.withOpacity(0.3),
            Colors.black.withOpacity(0.2),
            Colors.transparent,
          ])))),
          Positioned(
            top: 10,
            right: 10,
            child: GestureDetector(
              onTap: () {
                context.push(MasterScreen.routeName);
              },
              child: Icon(Icons.settings, color: Colors.black.withOpacity(0.5), size: 25.0),
            ),
          ),
        ],
      );
    }
  }

  Widget _salonTitle(String subTitle, String logoImageUrl, String salonName) {
    final screenW = MediaQuery.sizeOf(context).width;
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(subTitle.replaceAll(r'\n', '\n'), style: HbTypos.subTitle, textAlign: TextAlign.center),
        SizedBox(
          // width: screenW/2,
          child: CachedNetworkImage(
            imageUrl: logoImageUrl.replaceAll('https', 'http'),
            fit: BoxFit.cover,
          ),
        ),
        Column(
          children: [
            Padding(
                padding: EdgeInsets.symmetric(horizontal: screenW / 4),
                child: HbResponsiveButton(
                  onTap: () => _showSelectGenderBottomSheet(true),
                  btnText: '헤어상담 시작하기',
                  color: Colors.black,
                  borderRadius: HbRound.borderRadiusL,
                  btnTextStyle: HbTypos.btnSmallText.copyWith(color: Colors.white),
                  btnSize: HbSize.btnS.size,
                )),
            const SizedBox(height: 10.0),
            Padding(
                padding: EdgeInsets.symmetric(horizontal: screenW / 4),
                child: HbResponsiveButton(
                  onTap: () => _showSelectGenderBottomSheet(false),
                  btnText: '$salonName 매거진',
                  color: Colors.black,
                  borderRadius: HbRound.borderRadiusL,
                  btnTextStyle: HbTypos.btnSmallText.copyWith(color: Colors.white),
                  btnSize: HbSize.btnS.size,
                )),
          ],
        ),
      ],
    );
  }

  void _showSelectGenderBottomSheet(bool consulting) {
    showModalBottomSheet(
        context: context,
        builder: (context) {
          final screenW = MediaQuery.sizeOf(context).width;

          return IntrinsicHeight(
            child: Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: HbRound.borderRadiusL),
              width: screenW / 2,
              child: Padding(
                padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 20.0, bottom: 40.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '성별을 선택해주세요',
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 30.0),
                    HbResponsiveButton(
                      onTap: (){
                        if(consulting){
                          ref.read(customerViewModelProvider.notifier).selectGender(Gender.woman);
                          context.pop();
                          context.push(GuideScreen.routeName);
                        } else{
                          ref.read(customerViewModelProvider.notifier).selectGender(Gender.woman);
                          context.pop();
                          context.push('/home_screen/magazine');
                        }
                      },
                      btnText: '여자',
                      color: Colors.black,
                      borderRadius: HbRound.borderRadiusL,
                      btnTextStyle: HbTypos.btnSmallText.copyWith(color: Colors.white),
                      btnSize: HbSize.btnS.size,
                    ),
                    const SizedBox(height: 10.0),
                    HbResponsiveButton(
                      onTap: (){
                        if(consulting){
                          ref.read(customerViewModelProvider.notifier).selectGender(Gender.man);
                          context.pop();
                          context.push(GuideScreen.routeName);
                        } else{
                          ref.read(customerViewModelProvider.notifier).selectGender(Gender.man);
                          context.pop();
                          context.push('/home_screen/magazine');
                        }
                      },
                      btnText: '남자',
                      color: Colors.black,
                      borderRadius: HbRound.borderRadiusL,
                      btnTextStyle: HbTypos.btnSmallText.copyWith(color: Colors.white),
                      btnSize: HbSize.btnS.size,
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }
}
