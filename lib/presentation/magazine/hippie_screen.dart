import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/component/hb_header.dart';
import 'package:hbsalon/presentation/ui/component/hb_responsive_button.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

class HippieScreen extends StatelessWidget {
  static String get routeName => '/hippie_screen';

  HippieScreen({super.key});

  final List<String> imageUrls = [
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/ryh1i/btsIfjid3Ig/zWG6qAFLTkWcAcsRg2BAI0/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/knMQt/btsIfeBiBmb/eDslEk8TlmcxgaVAKMuYO0/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/mpUQp/btsIgLLVwsn/xc8GRNyyqYaI6V7PZO8hk0/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/uF8zo/btsIgFrpMGE/DVzDuIlf2NkajJ6tYAS77K/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/cdmLJt/btsIeHj8lL9/tVVIcJ57z1mPifthFBUG3k/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/skeGl/btsIb4F72lX/jwjnMRy52hKnnf2e6TrK20/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/Mm7gh/btsIcEz5I8H/ROCPZKbi032hEoA8jxSnB1/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/bcipgs/btsIbszxZ0C/PJcvmwbiSRzF4cAEYQpMz1/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/nrwbn/btsH7xJdM1z/kpaOwO7EjFbfL3r4bEqqHK/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/cKssR8/btsH8h6Xqm4/9Toh4GbbkQFH9jSaCKRIcK/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/crgG3c/btsH9KNhVR4/ph9kFyvMhKmpoi5rKSyWK0/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/Axs1I/btsIegTjmCg/eug040mSRPRP6XMPR7IH71/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/cIOTHd/btsIcFmHzhJ/YACEBvzWBaFm6vCSVjXP50/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/bd55ZG/btsIdgegGVa/K9K7KgL2cu1bjucurzdVw0/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/cOYcif/btsH97KnZ7D/BkxZTqhq34SFp7xGslwOM0/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/crDbYW/btsIbRMfxBm/BbZWEDYlprwVgk5CXid9Q1/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/BYAY1/btsH5KuUHLZ/55Y13bmGcJtrgTZxv0qYKK/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/WfOSd/btsHIfGVhVN/IyjKHlFMsF1GPUVGv5S8V0/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/ddLI1n/btsHBUD1hJT/X0EZqXoRkXuDsAyxOq8QBK/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/GVisY/btsHrZLUO6C/wLjSO9Ozt0dULPb7uWO4NK/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/c7IHnW/btsHqwQthqI/Oaizk9SZKa7JyEdMWdm37k/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/zktds/btsHkhZnhXU/RkXumA5BYHLJ7zJQLCS6sK/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/2h9Qo/btsIg4l7dKi/4M4KyS7dC8ElpWNc4RfHVk/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/cPafFV/btsIihkmTbj/OYHkzQrCkm2Us8kizBI66K/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/bB2pbW/btsIbhM2LMA/eokTfc6RpIoCgURBrH8HH1/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/EDhTS/btsIcQApTxM/7c0MKdBU7cLY6myEuioD2K/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/huJEr/btsIaHyePG2/Uck2kW9fUf1hj2cadEeic0/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/bPeigb/btsIbw2CPmU/HMHGwoK0hF94OGx1LshKdk/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/p1Eek/btsIbI23q2G/HsV2Kkxnb6cY3xq3K6c6I1/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/chrQS9/btsH8V4eoVt/Ht5jEV7ffTKDMIyXiklZI1/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/ZPjvi/btsH4qDag40/LxRf1NCkUCz4zDGgYlyXy0/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/nkAcG/btsHWVo2udd/4g50OHahapa0KhC8Yv6yC1/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/cpcPIv/btsHWblw6W9/cuTLwgUXKbC8DTMxnkU7Q0/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/r3qts/btsHS6DmDKK/xkXNRE0Dbs9PRW09O44MmK/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/ZR0i3/btsHSsmQEmv/6n9p1gpXXa93VpOjBnpD71/img_1080.jpg&scode=purple',
    'https://img1.daumcdn.net/thumb/C360x360/?fname=https://mud-kage.kakao.com/dn/fEDp3/btsHPqwMec3/13H0zsooKgjfBKgvSErj8k/img_1080.jpg&scode=purple'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const HbHeader(title: '히피펌'),
          Expanded(
            child: CustomScrollView(
              slivers: [
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(right: 24.0, left: 24.0, bottom: 20.0),
                    child: Text(
                      '히피펌을 한 내 모습을 확인해보세요',
                      style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                _generatedImgList(context),
                _button(),
                _listDivider(),
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(right: 24.0, left: 24.0, bottom: 20.0),
                    child: Text(
                      '무이 대치본점의 다양한 히피펌 스타일을 확인해보세요',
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

  Widget _generatedImgList(BuildContext context) {
    final screenW = MediaQuery.sizeOf(context).width;
    // final cardW = (screenW-15) / 4;
    const double cardW = 300;
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: SizedBox(
          height: cardW,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return Container(
                width: cardW,
                height: cardW,
                color: HbColor.midGrey,
                child: Image.asset(
                  'asset/images/hippie/${index+1}.webp'
                ),
              );
            },
            separatorBuilder: (_, index) => const SizedBox(width: 5.0),
            itemCount: 11,
          ),
        ),
      ),
    );
  }

  Widget _button() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
        child: HbResponsiveButton(
          onTap: () {},
          color: Colors.black,
          btnText: '히피펌 사진 추가 생성하기',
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
    return SliverGrid(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: HbColor.midGrey,
            ),
            child: CachedNetworkImage(imageUrl: imageUrls[index], fit: BoxFit.cover),
          );
        },
        childCount: 36,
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
