import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/domain/entity/hair_style.dart';
import 'package:hbsalon/domain/entity/hair_style_category.dart';
import 'package:hbsalon/presentation/consultation/view/home_screen.dart';
import 'package:hbsalon/presentation/onboarding/provider/customer_view_model.dart';
import 'package:hbsalon/presentation/onboarding/provider/loading_state_provider.dart';
import 'package:hbsalon/presentation/onboarding/view/loading_screen.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/component/hb_responsive_button.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';
import 'package:hbsalon/presentation/ui/size/hb_size.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

class SelectStyleBody extends ConsumerStatefulWidget {
  final List<GlobalKey> keys;
  final List<HairStyleCategory> styles;
  final List<String> categories;

  const SelectStyleBody({
    required this.keys,
    required this.styles,
    required this.categories,
    super.key,
  });

  @override
  ConsumerState<SelectStyleBody> createState() => _SelectStyleBodyState();
}

class _SelectStyleBodyState extends ConsumerState<SelectStyleBody> with SingleTickerProviderStateMixin {
  final List<double> _sliverObjectsGlobalOffset = [];

  late TabController _tabController;
  late ScrollController _scrollController;
  bool scrolling = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: widget.categories.length, vsync: this);
    _scrollController = ScrollController();

    _tabController.addListener(_scrollToIndex);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (int i = 0; i < widget.keys.length; i++) {
        final context = widget.keys[i].currentContext;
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
    final context = widget.keys[index].currentContext;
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
      final int nextIndex = currentIndex + 1 < widget.keys.length ? currentIndex + 1 : currentIndex;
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
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10.0),
        _tabBar(),
        Expanded(
          child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              for (int i = 0; i < widget.styles.length; i++) ..._styleList(widget.styles[i], widget.keys[i]),
            ],
          ),
        ),
        const SizedBox(height: 20.0),
        HbResponsiveButton(
          onTap: () async {
            final bool complete = ref.read(loadingStateProvider);
            final int count = ref.read(customerViewModelProvider).styleImages.length;
            print(count);
            if (count == 0) return;
            await ref.read(customerViewModelProvider.notifier).registerPreferredStyle();

            if (complete && count >= 1) {
              if (context.mounted) context.push(HomeScreen.routeName);
            } else if (count >= 1) {
              if (context.mounted) context.push(LoadingScreen.routeName);
            }
          },
          btnText: '원하는 스타일 선택하기',
          color: Colors.black,
          borderRadius: HbRound.borderRadiusL,
          btnTextStyle: HbTypos.btnSmallText.copyWith(color: Colors.white),
          btnSize: HbSize.btnS.size,
        ),
        const SizedBox(height: 15.0),
        HbResponsiveButton(
          onTap: () {
            final bool complete = ref.read(loadingStateProvider);

            if (complete) {
              context.push(HomeScreen.routeName);
            } else {
              context.push(LoadingScreen.routeName);
            }
          },
          btnText: 'AI 추천 스타일 받아보기',
          color: Colors.black,
          borderRadius: HbRound.borderRadiusL,
          btnTextStyle: HbTypos.btnSmallText.copyWith(color: Colors.white),
          btnSize: HbSize.btnS.size,
        ),
        const SizedBox(height: 20.0),
      ],
    );
  }

  Widget _tabBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: TabBar(
        controller: _tabController,
        tabs: widget.categories.map((e) => Tab(text: e)).toList(),
        labelColor: Colors.black,
        labelStyle: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600),
        unselectedLabelColor: HbColor.midGrey,
        unselectedLabelStyle: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.w500),
        isScrollable: true,
        indicatorColor: const Color(0xFF000001),
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorWeight: 3.0,
        dividerHeight: 0,
        tabAlignment: TabAlignment.start,
      ),
    );
  }

  List<Widget> _styleList(HairStyleCategory styleCategory, GlobalKey key) {
    return [
      SliverToBoxAdapter(child: Container(key: key)),
      SliverGrid(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final HairStyle hairStyle = styleCategory.styleList[index];
            final bool checked = ref.read(customerViewModelProvider.notifier).checkSelected(hairStyle);
            final String url = styleCategory.styleList[index].imageUrlList.first;
            if (url.isEmpty) {
              return GestureDetector(
                onTap: () {
                  print(styleCategory.styleList[index].id);
                  ref.read(customerViewModelProvider.notifier).selectStyle(hairStyle);
                },
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: HbRound.borderRadiusL,
                        color: HbColor.midGrey,
                      ),
                    ),
                    Positioned(
                      bottom: 15,
                      left: 15,
                      child: Text(
                        styleCategory.styleList[index].styleName,
                        style: const TextStyle(fontSize: 17.0, fontWeight: FontWeight.w600, color: Colors.black),
                      ),
                    ),
                    if (checked)
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: HbColor.primaryColor, width: 5.0),
                          borderRadius: HbRound.borderRadiusL,
                        ),
                      ),
                    if (checked)
                      Positioned(
                        top: 15,
                        right: 15,
                        child: Container(
                          decoration: BoxDecoration(color: HbColor.primaryColor, shape: BoxShape.circle),
                          width: 30.0,
                          height: 30.0,
                          child: const Center(child: Icon(Icons.check_rounded, size: 20.0, color: Colors.white)),
                        ),
                      ),
                  ],
                ),
              );
            } else {
              return GestureDetector(
                onTap: () {
                  print(styleCategory.styleList[index].id);
                  ref.read(customerViewModelProvider.notifier).selectStyle(hairStyle);
                },
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: HbRound.borderRadiusL,
                      child: CachedNetworkImage(
                        imageUrl: url.replaceAll('https', 'http'),
                        imageBuilder: (context, imageProvider) {
                          return Stack(
                            children: [
                              Image(image: imageProvider, fit: BoxFit.cover),
                              Positioned.fill(
                                  child: Container(
                                      decoration: BoxDecoration(
                                          borderRadius: HbRound.borderRadiusL,
                                          gradient: LinearGradient(
                                            end: Alignment.bottomCenter,
                                            begin: Alignment.topCenter,
                                            colors: [
                                              Colors.transparent,
                                              Colors.transparent,
                                              Colors.transparent,
                                              Colors.black.withOpacity(0.2),
                                              Colors.black.withOpacity(0.3),
                                              Colors.black.withOpacity(0.4),
                                              Colors.black.withOpacity(0.6),
                                            ],
                                          )))),
                              Positioned(
                                bottom: 15,
                                left: 15,
                                child: Text(
                                  styleCategory.styleList[index].styleName,
                                  style: const TextStyle(fontSize: 17.0, fontWeight: FontWeight.w600, color: Colors.white),
                                ),
                              ),
                            ],
                          );
                        },
                        fit: BoxFit.cover,
                        placeholder: (context, url) {
                          return Container(color: HbColor.lightGrey);
                        },
                        errorWidget: (context, url, error) {
                          return Container(color: HbColor.midGrey);
                        },
                      ),
                    ),
                    if (checked)
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: HbColor.primaryColor, width: 5.0),
                          borderRadius: HbRound.borderRadiusL,
                        ),
                      ),
                    if (checked)
                      Positioned(
                        top: 15,
                        right: 15,
                        child: Container(
                          decoration: BoxDecoration(color: HbColor.primaryColor, shape: BoxShape.circle),
                          width: 30.0,
                          height: 30.0,
                          child: const Center(child: Icon(Icons.check_rounded, size: 20.0, color: Colors.white)),
                        ),
                      ),
                  ],
                ),
              );
            }
          },
          childCount: styleCategory.styleList.length,
        ),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10.0,
          crossAxisSpacing: 10.0,
          childAspectRatio: 2 / 1,
        ),
      ),
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: Divider(
            thickness: 1.0,
            color: HbColor.midGrey,
          ),
        ),
      ),
    ];
  }
}
