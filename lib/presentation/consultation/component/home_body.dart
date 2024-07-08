import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/domain/entity/hair_style.dart';
import 'package:hbsalon/domain/entity/hair_style_category.dart';
import 'package:hbsalon/presentation/consultation/component/ai_style_button.dart';
import 'package:hbsalon/presentation/consultation/view/recommended_style_screen.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';

class HomeBody extends StatefulWidget {
  final List<String> categories;
  final List<GlobalKey> keys;
  final List<HairStyleCategory> styles;
  final List<String> customerImages;

  const HomeBody({
    required this.categories,
    required this.keys,
    required this.styles,
    required this.customerImages,
    super.key,
  });

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> with SingleTickerProviderStateMixin {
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _tabBar(),
        _body(),
      ],
    );
  }

  Widget _tabBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: TabBar(
        controller: _tabController,
        tabs: widget.categories.map((e) => Tab(text: e)).toList(),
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
    return Expanded(
      child: Stack(
        children: [
          Positioned(top: 0, left: 0, right: 0, bottom: 0, child: Container(color: Colors.white)),
          CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverToBoxAdapter(
                child: GestureDetector(
                  onTap: () {
                    context.push(RecommendedStyleScreen.routeName);
                  },
                  child: AiStyleButton(key: widget.keys[0], imageUrlList: widget.customerImages),
                ),
              ),
              for (int i = 0; i < widget.styles.length; i++) ..._styleList(widget.styles[i], widget.keys[i + 1]),
              const SliverToBoxAdapter(child: SizedBox(height: 200.0)),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _styleList(HairStyleCategory category, GlobalKey key) {
    final double screenW = MediaQuery.sizeOf(context).width;
    final double photoW = screenW / 4;

    return category.styleList.asMap().entries.map((entry) {
      int index = entry.key;
      HairStyle hairStyle = entry.value;

      return SliverToBoxAdapter(
        key: index == 0 ? key : null, // 첫 번째 항목에만 key를 할당
        child: Column(
          children: [
            GestureDetector(
              onTap: () => context.push('/style_detail/${hairStyle.id}/${hairStyle.styleName}'),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
                child: Container(
                  color: Colors.transparent,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        hairStyle.styleName,
                        style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600),
                      ),
                      const Icon(Icons.chevron_right_rounded, size: 30.0, color: Colors.black),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10.0),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: SizedBox(
                height: photoW,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, idx) {
                    return GestureDetector(
                      onTap: () => context.push('/style_detail/${hairStyle.id}/${hairStyle.styleName}'),
                      child: SizedBox(
                        width: photoW,
                        height: photoW,
                        child: CachedNetworkImage(
                          imageUrl: hairStyle.imageUrlList[idx],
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
                  separatorBuilder: (context, idx) => const SizedBox(width: 10.0),
                  itemCount: hairStyle.imageUrlList.length,
                ),
              ),
            ),
            const SizedBox(height: 25.0),
            Divider(thickness: 15.0, color: HbColor.lightGrey),
            const SizedBox(height: 20.0),
          ],
        ),
      );
    }).toList();
  }
}
