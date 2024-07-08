import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/core/notification/notification_service.dart';
import 'package:hbsalon/domain/entity/hair_style.dart';
import 'package:hbsalon/domain/entity/hair_style_category.dart';
import 'package:hbsalon/domain/entity/salon.dart';
import 'package:hbsalon/presentation/consultation/component/ai_style_button.dart';
import 'package:hbsalon/presentation/consultation/component/home_body.dart';
import 'package:hbsalon/presentation/consultation/provider/home_state.dart';
import 'package:hbsalon/presentation/consultation/provider/home_state_provider.dart';
import 'package:hbsalon/presentation/consultation/view/recommended_style_screen.dart';
import 'package:hbsalon/presentation/error_screen.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';

class HomeScreen extends ConsumerStatefulWidget {
  static String get routeName => '/home_screen';

  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> with SingleTickerProviderStateMixin {
  String backgroundImageUrl =
      'https://search.pstatic.net/common/?src=http%3A%2F%2Fblogfiles.naver.net%2FMjAyNDAzMTBfOTkg%2FMDAxNzEwMDU1MjIwNDAx.A65rkbqaYZWrskKXIJ6C4k4l3hsSkVKc2J91b1cH5hIg.7X1ww9_O1zhUAVjagUFqOGdupPjRDBrX6S0N6R8t8dcg.JPEG%2F%25B9%25AB%25C0%25CC_%25282%2529.jpg';

  @override
  Widget build(BuildContext context) {
    final homeState = ref.watch(homeStateProvider);

    switch (homeState) {
      case AsyncData(:final value):
        List<String> categories = List.from(value.categories);
        categories.insert(0, 'AI 추천 스타일');

        return SafeArea(
          bottom: false,
          top: false,
          child: Scaffold(
            backgroundColor: Colors.white,
            body: Stack(
              fit: StackFit.expand,
              children: [
                _backgroundImage(backgroundImageUrl),
                Positioned.fill(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _title(value.salon),
                      Expanded(
                        child: HomeBody(
                          categories: categories,
                          keys: List.generate(categories.length, (index) => GlobalKey()),
                          styles: value.styles,
                          customerImages: value.customerImages,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      case AsyncError():
        return const ErrorScreen();
      case _:
        return const Scaffold(
          appBar: null,
          backgroundColor: Colors.black,
          body: Center(child: CircularProgressIndicator(color: Colors.white)),
        );
    }
  }

  Widget _backgroundImage(String backgroundImageUrl) {
    final screenH = MediaQuery.sizeOf(context).height;

    if (backgroundImageUrl.isEmpty) {
      return Container(height: screenH / 2, color: Colors.white);
    } else {
      return SizedBox(
        height: screenH / 2,
        child: Stack(
          children: [
            CachedNetworkImage(
              imageUrl: backgroundImageUrl,
              width: double.infinity,
              height: screenH / 2,
              fit: BoxFit.cover,
              placeholder: (context, url){
                return Container(color: HbColor.skeletonGrey);
              },
              errorWidget: (context, url, error) {
                return Container(color: HbColor.skeletonGrey);
              },
            ),
            SizedBox(width: double.infinity, height: screenH / 3, child: Container(color: Colors.black.withOpacity(0.6))),
          ],
        ),
      );
    }
  }

  Widget _title(Salon salon) {
    return Padding(
      padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 40.0, bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            salon.description,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17.0,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            salon.salonName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 60.0,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
