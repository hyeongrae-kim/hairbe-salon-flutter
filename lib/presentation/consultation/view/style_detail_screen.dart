import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/presentation/consultation/component/image_list_item.dart';
import 'package:hbsalon/presentation/consultation/provider/style_detail_state.dart';
import 'package:hbsalon/presentation/consultation/provider/style_detail_state_provider.dart';
import 'package:hbsalon/presentation/error_screen.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/component/hb_header.dart';
import 'package:hbsalon/presentation/ui/component/hb_responsive_button.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';
import 'package:shimmer/shimmer.dart';

class StyleDetailScreen extends ConsumerWidget {
  final int styleId;
  final String styleName;

  static String get routeName => '/style_detail/:id/:styleName';

  const StyleDetailScreen({
    required this.styleId,
    required this.styleName,
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewState = ref.watch(styleDetailStateProvider(styleId));

    switch (viewState) {
      case AsyncData(:final value):
        return _detailView(value);
      case AsyncError():
        return const ErrorScreen();
      case _:
        return const Scaffold(
          appBar: null,
          backgroundColor: Colors.white,
          body: Center(child: CircularProgressIndicator(color: Colors.black)),
        );
    }
  }

  Widget _detailView(StyleDetailState styleDetailState) {
    final bool generated = styleDetailState.customerImages.isNotEmpty;
    final String guide = generated ? '$styleName을 한 내 모습을 생성했어요' : '$styleName을 한 내 모습을 생성했어요';
    final String buttonName = generated ? '$styleName 사진 추가 생성하기' : '$styleName을 한 내 사진 생성해보기';

    return Scaffold(
      body: Column(
        children: [
          HbHeader(title: styleName),
          Expanded(
            child: CustomScrollView(
              slivers: [
                if (generated)
                  SliverToBoxAdapter(
                      child: Padding(
                          padding: const EdgeInsets.only(right: 24.0, left: 24.0, bottom: 20.0),
                          child: Text(
                            guide,
                            style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600),
                          ))),
                if (generated) _generatedImgList(styleDetailState.customerImages),
                _button(buttonName),
                _listDivider(),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 24.0, left: 24.0, bottom: 20.0),
                    child: Text(
                      '다양한 $styleName 스타일을 확인해보세요',
                      style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                _designerPhotoGridView(styleDetailState.designerImages),
                const SliverToBoxAdapter(child: SizedBox(height: 100.0)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _listDivider() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: Divider(thickness: 15.0, color: HbColor.lightGrey),
      ),
    );
  }

  Widget _generatedImgList(List<String> images) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: SizedBox(
          height: 300.0,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final url = images.length > index ? images[index] : "";
              if (url.isEmpty) {
                return Shimmer(
                  gradient: HbColor.shimmerGradient,
                  child: Container(width: 300.0, height: 300.0, color: HbColor.lightGrey),
                );
              } else {
                return ImageListItem(imageUrl: images[index], width: 300.0);
              }
            },
            separatorBuilder: (_, index) => const SizedBox(width: 10.0),
            itemCount: 16,
          ),
        ),
      ),
    );
  }

  Widget _button(String buttonName) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
        child: HbResponsiveButton(
          onTap: () {},
          color: Colors.black,
          btnText: buttonName,
          borderRadius: HbRound.borderRadiusL,
          btnTextStyle: const TextStyle(
            fontSize: 17.0,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
          btnSize: 20.0,
        ),
      ),
    );
  }

  Widget _designerPhotoGridView(List<String> images) {
    return SliverGrid(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          return CachedNetworkImage(
            imageUrl: images[index],
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(color: HbColor.skeletonGrey),
            errorWidget: (context, url, error) {
              return Container(color: HbColor.skeletonGrey);
            },
          );
        },
        childCount: images.length,
      ),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 5.0,
        crossAxisSpacing: 5.0,
        childAspectRatio: 1,
      ),
    );
  }
}
