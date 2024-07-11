import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/presentation/onboarding/provider/customer_view_model.dart';
import 'package:hbsalon/presentation/ui/component/hb_header.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';

import '../ui/color/hb_color.dart';
import '../ui/component/hb_responsive_button.dart';

class TestScreen extends ConsumerWidget {
  static String get routeName => '/test_screen';

  const TestScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _detailView();
  }

  Widget _detailView() {
    const bool generated = false;
    const String guide = ' 한 내 모습을 생성했어요';
    const String buttonName = ' 내 사진 생성해보기';

    return Scaffold(
      body: Column(
        children: [
          HbHeader(title: 'sample'),
          Expanded(
            child: CustomScrollView(
              slivers: [
                _button(buttonName),
                _listDivider(),
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(right: 24.0, left: 24.0, bottom: 20.0),
                    child: Text(
                      '다양한 스타일을 확인해보세요',
                      style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                _designerPhotoGridView(),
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

  Widget _designerPhotoGridView() {
    List<String> images = List.generate(33, (index) => 'asset/images/full/${index + 51}.webp');
    return SliverGrid(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          return Image.asset(
            images[index],
            fit: BoxFit.cover,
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
