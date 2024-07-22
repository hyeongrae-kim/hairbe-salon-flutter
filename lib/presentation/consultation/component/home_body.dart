import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/domain/entity/hair_style.dart';
import 'package:hbsalon/domain/entity/hair_style_category.dart';
import 'package:hbsalon/presentation/consultation/component/image_list_item.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';
import 'package:shimmer/shimmer.dart';

class HomeBody extends StatefulWidget {
  final List<String> categories;
  final List<HairStyleCategory> styles;
  final List<GlobalKey> keys;

  const HomeBody({
    required this.categories,
    required this.styles,
    required this.keys,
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
      child: Container(
        color: Colors.white,
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            for (int i = 0; i < widget.styles.length; i++) _styleList(widget.styles[i], widget.keys[i]),
            const SliverToBoxAdapter(child: SizedBox(height: 200.0)),
          ],
        ),
      ),
    );
  }

  Widget _styleList(HairStyleCategory category, GlobalKey key) {
    final double screenW = MediaQuery.sizeOf(context).width;
    final double photoW = screenW / 4;
    final bool aiStyle = category.category.contains('AI');

    List<Widget> stylePhotos = category.styleList.asMap().entries.map((entry) {
      HairStyle hairStyle = entry.value;
      return Column(
        children: [
          GestureDetector(
              onTap: () => context.push('/style_detail/${hairStyle.id}/${hairStyle.styleName}'),
              child: Padding(
                  padding: EdgeInsets.only(bottom: 20.0, top: entry.key != 0 ? 20 : 0),
                  child: Container(
                      color: Colors.transparent,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            hairStyle.styleName,
                            style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w400, color: aiStyle ? Colors.black : Colors.black),
                          ),
                          Icon(Icons.chevron_right_rounded, size: 28.0, color: aiStyle ? Colors.black : Colors.black),
                        ],
                      )))),
          SizedBox(
            height: photoW,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, idx) {
                final url = hairStyle.imageUrlList.length > idx ? hairStyle.imageUrlList[idx] : "";
                if (url.isEmpty) {
                  return Shimmer(
                    gradient: HbColor.shimmerGradient,
                    child: Container(width: photoW, height: photoW, color: HbColor.lightGrey),
                  );
                } else {
                  return GestureDetector(
                    onTap: () => context.push('/style_detail/${hairStyle.id}/${hairStyle.styleName}'),
                    child: ImageListItem(imageUrl: url, width: photoW),
                  );
                }
              },
              separatorBuilder: (context, idx) => const SizedBox(width: 10.0),
              itemCount: aiStyle
                  ? hairStyle.imageUrlList.length < 6
                      ? 6
                      : hairStyle.imageUrlList.length
                  : hairStyle.imageUrlList.length,
            ),
          ),
        ],
      );
    }).toList();

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              key: key,
              padding: const EdgeInsets.only(top: 25.0, bottom: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    '| ${category.category}',
                    style: const TextStyle(color: Colors.black, fontSize: 30.0, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(width: 15.0),
                  Expanded(child: Divider(thickness: 1, color: HbColor.midGrey)),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: HbRound.borderRadiusXl,
                color: HbColor.lightGrey,
                boxShadow: [
                  BoxShadow(
                    color: HbColor.deepDarkGrey.withOpacity(0.5),
                    blurRadius: 6.0,
                    spreadRadius: 0.0,
                    offset: const Offset(0, 0),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 20.0, bottom: 30.0),
                child: Column(
                  children: stylePhotos,
                ),
              ),
            ),
            const SizedBox(height: 25.0),
            // Divider(thickness: 15.0, color: aiStyle ? HbColor.lightGrey : HbColor.lightGrey),
          ],
        ),
      ),
    );
  }
}
