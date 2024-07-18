import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/domain/entity/salon.dart';
import 'package:hbsalon/presentation/consultation/component/home_body.dart';
import 'package:hbsalon/presentation/consultation/provider/home_body_provider.dart';
import 'package:hbsalon/presentation/consultation/provider/home_state_provider.dart';
import 'package:hbsalon/presentation/error_screen.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';

class HomeScreen extends ConsumerStatefulWidget {
  static String get routeName => '/home_screen';

  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    final homeState = ref.watch(homeStateProvider);
    final keys = ref.watch(homeBodyProvider);

    switch (homeState) {
      case AsyncData(:final value):
        return PopScope(
          canPop: false,
          child: SafeArea(
            bottom: false,
            top: false,
            child: Scaffold(
              backgroundColor: Colors.white,
              body: Stack(
                fit: StackFit.expand,
                children: [
                  _backgroundImage(value.salon.backgroundImageUrl),
                  Positioned.fill(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _title(value.salon),
                        Expanded(
                          child: HomeBody(
                            categories: value.categories,
                            styles: value.styles,
                            keys: keys,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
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
              imageUrl: backgroundImageUrl.replaceAll('https', 'http'),
              width: double.infinity,
              height: screenH / 2,
              fit: BoxFit.cover,
              placeholder: (context, url) {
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
    final String description = salon.description.replaceAll(r'\n', '\n');
    return Padding(
      padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 40.0, bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                description,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
              GestureDetector(
                  onTap: () {
                    ref.read(homeStateProvider.notifier).updateWhenRefresh();
                  },
                  child: const Icon(
                    Icons.refresh_rounded,
                    size: 20.0,
                    color: Colors.white,
                  )),
            ],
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
