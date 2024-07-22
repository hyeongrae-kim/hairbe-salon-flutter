import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hbsalon/presentation/ui/calculate_widget_size_util.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';

class AiStyleButton extends StatefulWidget {
  final List<String> imageUrlList;

  const AiStyleButton({
    required this.imageUrlList,
    super.key,
  });

  @override
  State<AiStyleButton> createState() => _AiStyleButtonState();
}

class _AiStyleButtonState extends State<AiStyleButton> {
  late PageController _pageController;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: 2,
      viewportFraction: 0.33,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _timer = Timer.periodic(const Duration(milliseconds: 5000), (Timer timer) {
        int tmpPage = _pageController.hasClients ? (_pageController.page?.toInt() ?? 0) : 0;
        int nextPage = tmpPage + 1;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 450),
          curve: Curves.linear,
        );
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double photoSize = MediaQuery.sizeOf(context).width * 0.33;

    return SizedBox(
      height: photoSize,
      width: double.infinity,
      child: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return Transform.translate(
                offset: Offset(-(photoSize / 2), 0),
                child: SizedBox(
                  width: photoSize,
                  height: photoSize,
                  child: CachedNetworkImage(
                    imageUrl: widget.imageUrlList[index % widget.imageUrlList.length],
                    fit: BoxFit.cover,
                    placeholder: (context, url) {
                      return Container(color: HbColor.skeletonGrey);
                    },
                    errorWidget: (context, url, error) {
                      return Container(color: HbColor.skeletonGrey);
                    },
                  ),
                ),
              );
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: photoSize / 2 - photoSize * 0.005,
                height: photoSize,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    Colors.black.withOpacity(0.8),
                    Colors.black.withOpacity(0.6),
                    Colors.transparent,
                  ]),
                ),
              ),
              Container(width: photoSize, height: photoSize, color: Colors.transparent),
              Container(
                width: photoSize,
                height: photoSize,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.4),
                    Colors.black.withOpacity(0.8),
                  ]),
                ),
              ),
              Expanded(
                child: Container(
                  height: photoSize,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.8),
                        Colors.black.withOpacity(0.8),
                        Colors.black.withOpacity(0.8),
                        Colors.black,
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: CalculateWidgetSizeUtil.calOneLineTextWidth(
                      text: 'AI가 추천해준 스타일을 한 내 모습을 확인해보세요!',
                      style: TextStyle(fontSize: 15.0, color: HbColor.midGrey, fontWeight: FontWeight.w700),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('AI 추천 스타일', style: TextStyle(fontSize: 28.0, color: Colors.white, fontWeight: FontWeight.w700)),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: HbRound.borderRadiusXl,
                            color: Colors.grey.withOpacity(
                              0.5,
                            ),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 6.0),
                            child: Center(
                              child: Text(
                                '확인해보기',
                                style: TextStyle(fontSize: 15.0, color: Colors.white, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  Text(
                    '나의 취향과 얼굴형을 기반으로,\nAI가 추천해준 스타일을 한 내 모습을 확인해보세요!',
                    style: TextStyle(
                        fontSize: 15.0,
                        color: HbColor.midGrey,
                        fontWeight: FontWeight.w700,
                        shadows: [Shadow(color: Colors.black.withOpacity(0.5), blurRadius: 5.0)]),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
