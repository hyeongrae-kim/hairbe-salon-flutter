import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/magazine/component/ai_style_button.dart';
import 'package:hbsalon/presentation/magazine/hippie_screen.dart';
import 'package:hbsalon/presentation/magazine/recommended_style_screen.dart';
import 'package:hbsalon/presentation/magazine/style_detail_screen.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';

class MagazineScreen extends StatefulWidget {
  static String get routeName => '/magazine_screen';

  const MagazineScreen({super.key});

  @override
  State<MagazineScreen> createState() => _MagazineScreenState();
}

class _MagazineScreenState extends State<MagazineScreen> with SingleTickerProviderStateMixin {
  String backgroundImageUrl =
      'https://search.pstatic.net/common/?src=http%3A%2F%2Fblogfiles.naver.net%2FMjAyNDAzMTBfOTkg%2FMDAxNzEwMDU1MjIwNDAx.A65rkbqaYZWrskKXIJ6C4k4l3hsSkVKc2J91b1cH5hIg.7X1ww9_O1zhUAVjagUFqOGdupPjRDBrX6S0N6R8t8dcg.JPEG%2F%25B9%25AB%25C0%25CC_%25282%2529.jpg';

  late TabController _tabController;
  late ScrollController _scrollController;
  final List<double> _sliverObjectsGlobalOffset = [];
  final List<GlobalKey> _keys = [GlobalKey(), GlobalKey(), GlobalKey(), GlobalKey(), GlobalKey(), GlobalKey()];
  bool scrolling = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
    _scrollController = ScrollController();

    _tabController.addListener(_scrollToIndex);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (int i = 0; i < _keys.length; i++) {
        final context = _keys[i].currentContext;
        if (context == null) return;
        final object = context.findRenderObject();
        if (object == null) return;
        final offset = object.getTransformTo(null).getTranslation().y;

        _sliverObjectsGlobalOffset.add(offset);
      }
      _scrollController.addListener(_updateTabOnScroll);
      _scrollController.addListener(_updateAppBarOnScroll);
    });
  }

  void _scrollToIndex() {
    if (!_tabController.indexIsChanging) return;

    final int index = _tabController.index;
    _scrollController.removeListener(_updateTabOnScroll);
    final context = _keys[index].currentContext;
    if (context != null) {
      Scrollable.ensureVisible(context, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut).then((_) {
        _scrollController.addListener(_updateTabOnScroll);
      });
    }
  }

  void _updateAppBarOnScroll() {
    if (_scrollController.position.pixels > 0 && !scrolling) {
      setState(() => scrolling = true);
    } else if (_scrollController.position.pixels <= 0 && scrolling) {
      setState(() => scrolling = false);
    }
  }

  void _updateTabOnScroll() {
    _tabController.removeListener(_scrollToIndex);
    final int currentIndex = _tabController.index;
    final ScrollDirection scrollDirection = _scrollController.position.userScrollDirection;
    final scrollPosition = _scrollController.offset;

    if (scrollDirection == ScrollDirection.reverse) {
      final int nextIndex = currentIndex + 1 < _keys.length ? currentIndex + 1 : currentIndex;
      final objectPosition = _sliverObjectsGlobalOffset[nextIndex] - _sliverObjectsGlobalOffset[0];
      if (scrollPosition >= objectPosition) {
        _tabController.animateTo(nextIndex);
      }
    } else {
      final int prevIndex = currentIndex - 1 >= 0 ? currentIndex - 1 : 0;
      final objectPosition = _sliverObjectsGlobalOffset[prevIndex] - _sliverObjectsGlobalOffset[0];
      if (scrollPosition <= objectPosition) {
        _tabController.animateTo(prevIndex);
      }
    }
    _tabController.addListener(_scrollToIndex);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                  _title(),
                  _tabBar(),
                  _body(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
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
            CachedNetworkImage(imageUrl: backgroundImageUrl, width: double.infinity, height: screenH / 2, fit: BoxFit.cover),
            SizedBox(width: double.infinity, height: screenH / 3, child: Container(color: Colors.black.withOpacity(0.6))),
          ],
        ),
      );
    }
  }

  Widget _title() {
    return const Padding(
      padding: EdgeInsets.only(left: 24.0, right: 24.0, top: 40.0, bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '유일 "무이"한 프리미엄 헤어살롱',
            style: TextStyle(
              color:  Colors.white,
              fontSize: 17.0,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            '무이 대치본점',
            style: TextStyle(
              color: Colors.white,
              fontSize: 60.0,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: TabBar(
        controller: _tabController,
        tabs: const [Tab(text: "AI 추천 스타일"), Tab(text: "인기 스타일"), Tab(text: "커트"), Tab(text: "펌"), Tab(text: "앞머리"), Tab(text: "기장")],
        labelColor: Colors.white,
        labelStyle: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600),
        unselectedLabelColor: HbColor.midGrey,
        unselectedLabelStyle: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.w500),
        isScrollable: true,
        indicatorColor: Colors.white,
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorWeight: 3.0,
        dividerHeight: 0,
        tabAlignment: TabAlignment.start,
      ),
    );
  }

  Widget _body() {
    final screenW = MediaQuery.sizeOf(context).width;
    final double photoSize = MediaQuery.sizeOf(context).width * 0.33;
    final cardW = (screenW - 15 - 48) / 2;

    final List<String> hotStyle = [
      'asset/images/editor/layered_button1.webp',
      'asset/images/editor/layered_button2.webp',
      'asset/images/editor/hush_button1.webp',
      'asset/images/editor/hush_button2.webp',
      'asset/images/editor/hippie_button1.webp',
      'asset/images/editor/hippie_button2.webp',
      'asset/images/editor/bob_button1.webp',
      'asset/images/editor/bob_button2.webp',
    ];
    final List<String> hotStyleNames = ['레이어드컷', '허쉬컷', '히피펌', '단발'];

    final List<String> cutStyle = [
      'asset/images/editor/layered_button1.webp',
      'asset/images/editor/layered_button2.webp',
      'asset/images/editor/hush_button1.webp',
      'asset/images/editor/hush_button2.webp',
      'asset/images/editor/tessle_button1.webp',
      'asset/images/editor/tessle_button2.webp',
      'asset/images/editor/slick_button1.webp',
      'asset/images/editor/slick_button2.webp',
      'asset/images/editor/hime_button1.webp',
      'asset/images/editor/hime_button2.webp',
    ];
    final List<String> cutStyleNames = [
      '레이어드컷', '허쉬컷', '태슬컷', '슬릭컷', '히메컷'
    ];

    final List<String> permStyle = [
      'asset/images/editor/layered_perm_button1.webp',
      'asset/images/editor/layered_perm_button2.webp',
      'asset/images/editor/hush_perm_button1.webp',
      'asset/images/editor/hush_perm_button2.webp',
      'asset/images/editor/build_perm_button1.webp',
      'asset/images/editor/build_perm_button2.webp',
      'asset/images/editor/hippie_button1.webp',
      'asset/images/editor/hippie_button2.webp',
      'asset/images/editor/jelly_perm_button1.jpg',
      'asset/images/editor/jelly_perm_button2.jpg',
      'asset/images/editor/slick_perm_button1.webp',
      'asset/images/editor/slick_perm_button2.webp',
    ];
    final List<String> permStyleNames = [
      '레이어드펌', '허쉬펌', '빌드펌', '히피펌', '젤리펌', '슬릭펌'
    ];

    final List<String> bangsStyle = [
      'asset/images/editor/full_button1.webp',
      'asset/images/editor/full_button2.webp',
      'asset/images/editor/soft_button1.webp',
      'asset/images/editor/soft_button2.webp',
      'asset/images/editor/side_button1.webp',
      'asset/images/editor/side_button2.webp',
    ];
    final List<String> bangsStyleNames = [
      '풀뱅', '소프트풀뱅', '사이드뱅'
    ];

    final List<String> lengthStyle = [
      'asset/images/editor/long_button1.webp',
      'asset/images/editor/long_button2.webp',
      'asset/images/editor/medium_button1.webp',
      'asset/images/editor/medium_button2.webp',
      'asset/images/editor/bob_button1.webp',
      'asset/images/editor/bob_button2.webp',
      'asset/images/editor/short_button1.webp',
      'asset/images/editor/short_button2.webp',
    ];

    final List<String> lengthStyleNames = [
      '장발', '중단발', '단발', '숏컷'
    ];

    return Expanded(
      child: Stack(
        children: [
          // Positioned(top: 20 + photoSize, left: 0, right: 0, bottom: 0, child: Container(color: Colors.white)),
          Positioned(top: 0, left: 0, right: 0, bottom: 0, child: Container(color: Colors.white)),
          CustomScrollView(
            controller: _scrollController,
            slivers: [
              // SliverToBoxAdapter(key: _keys[0], child: const SizedBox(height: 20.0)),
              SliverToBoxAdapter(
                child: GestureDetector(
                  onTap: () {
                    context.push(RecommendedStyleScreen.routeName);
                  },
                  child: AiStyleButton(key: _keys[0]),
                ),
              ),
              ..._styleList('인기 스타일', _keys[1], hotStyle, cardW, hotStyleNames),
              ..._styleList('커트', _keys[2], cutStyle, cardW, cutStyleNames),
              ..._styleList('펌', _keys[3], permStyle, cardW, permStyleNames),
              ..._styleList('앞머리', _keys[4], bangsStyle, cardW, bangsStyleNames),
              ..._styleList('기장', _keys[5], lengthStyle, cardW, lengthStyleNames),
              const SliverToBoxAdapter(child: SizedBox(height: 200.0)),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _styleList(String name, GlobalKey key, List<String> assetImages, double cardW, List<String> styleNames) {
    return [
      SliverToBoxAdapter(
          key: key,
          child: Padding(
              padding: const EdgeInsets.only(top: 20.0, right: 24.0, left: 24.0),
              child: Text(
                name,
                style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600),
              ))),
      const SliverToBoxAdapter(child: SizedBox(height: 10.0)),
      SliverGrid(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            return GestureDetector(
              onTap: (){
                if(styleNames[index] == '레이어드컷'){
                  context.push(StyleDetailScreen.routeName);
                } else if(styleNames[index] == '히피펌'){
                  context.push(HippieScreen.routeName);
                }
              },
              child: Padding(
                padding: EdgeInsets.only(left: index % 2 == 0 ? 24.0 : 0, right: index % 2 == 0 ? 0 : 24.0),
                child: Stack(
                  children: [
                    Container(
                      width: cardW,
                      decoration: BoxDecoration(
                        borderRadius: HbRound.borderRadiusL,
                        color: HbColor.midGrey,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.only(topLeft: HbRound.radiusL, bottomLeft: HbRound.radiusL),
                              child: Image.asset(
                                assetImages[index * 2],
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.only(topRight: HbRound.radiusL, bottomRight: HbRound.radiusL),
                              child: Image.asset(
                                assetImages[index * 2 + 1],
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned.fill(
                        child: Container(
                            decoration: BoxDecoration(
                                borderRadius: HbRound.borderRadiusL,
                                gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [
                                  Colors.black.withOpacity(0.4),
                                  Colors.transparent,
                                  Colors.transparent,
                                  Colors.transparent,
                                ])))),
                    Positioned(
                      bottom: 10.0,
                      left: 15.0,
                      child: Text(
                        styleNames[index],
                        style: const TextStyle(fontSize: 20.0, color: Colors.white, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          childCount: assetImages.length ~/ 2,
        ),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10.0,
          crossAxisSpacing: 15.0,
          childAspectRatio: 2 / 1,
        ),
      ),
    ];
  }
}
