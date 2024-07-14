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

class StyleDetailScreen extends ConsumerStatefulWidget {
  final int styleId;
  final String styleName;

  static String get routeName => '/style_detail/:id/:styleName';

  const StyleDetailScreen({
    required this.styleId,
    required this.styleName,
    super.key,
  });

  @override
  ConsumerState<StyleDetailScreen> createState() => _StyleDetailScreenState();
}

class _StyleDetailScreenState extends ConsumerState<StyleDetailScreen> {
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    final viewState = ref.watch(styleDetailStateProvider(widget.styleId));
    print(widget.styleId);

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
    final String guide = generated ? '${widget.styleName}을 한 내 모습을 생성했어요' : '${widget.styleName}을 한 내 모습을 생성해보세요';
    final String buttonName = generated ? '${widget.styleName} 사진 추가 생성하기' : '${widget.styleName}을 한 내 사진 생성해보기';

    return Scaffold(
      body: Column(
        children: [
          HbHeader(title: widget.styleName),
          Expanded(
            child: CustomScrollView(
              slivers: [
                  SliverToBoxAdapter(
                      child: Padding(
                          padding: const EdgeInsets.only(right: 24.0, left: 24.0, bottom: 20.0),
                          child: Text(
                            guide,
                            style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600),
                          ))),
                if (generated) _generatedImgList(styleDetailState.customerImages),
                if (!generated) _button(buttonName, widget.styleId),
                _listDivider(),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 24.0, left: 24.0, bottom: 20.0),
                    child: Text(
                      '다양한 ${widget.styleName} 스타일을 확인해보세요',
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
        padding: const EdgeInsets.only(bottom: 20.0, top: 20.0),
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
                return GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        final screenW = MediaQuery.sizeOf(context).width;
                        return Dialog(
                          child: ClipRRect(borderRadius: HbRound.borderRadiusL, child: ImageListItem(imageUrl: images[index], width: screenW / 1.2)),
                        );
                      },
                    );
                  },
                  child: ImageListItem(imageUrl: images[index], width: 300.0),
                );
              }
            },
            separatorBuilder: (_, index) => const SizedBox(width: 10.0),
            itemCount: images.length < 8 ? 8 : images.length,
          ),
        ),
      ),
    );
  }

  Widget _button(String buttonName, int id) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 20.0),
        child: HbResponsiveButton(
          onTap: () async {
            if(_loading) return;
            setState(() => _loading = true);
            try {
              await ref.read(styleDetailStateProvider(widget.styleId).notifier).requestAdditionalPhotos(widget.styleId);
              setState(() => _loading = false);
              print('success');
            } catch (e) {
              setState(() => _loading = false);
            }
          },
          color: _loading ? HbColor.midGrey : Colors.black,
          btnText: buttonName,
          borderRadius: HbRound.borderRadiusL,
          btnTextStyle: TextStyle(
            fontSize: 17.0,
            color: _loading ? Colors.black : Colors.white,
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
          return GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) {
                  final screenW = MediaQuery.sizeOf(context).width;
                  return Dialog(
                    child: ClipRRect(borderRadius: HbRound.borderRadiusL, child: ImageListItem(imageUrl: images[index], width: screenW / 1.5)),
                  );
                },
              );
            },
            child: ImageListItem(imageUrl: images[index], width: double.infinity),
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
