import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:shimmer/shimmer.dart';

class ImageListItem extends StatefulWidget {
  final String imageUrl;
  final double width;

  const ImageListItem({super.key, required this.imageUrl, required this.width});

  @override
  ImageListItemState createState() => ImageListItemState();
}

class ImageListItemState extends State<ImageListItem> with AutomaticKeepAliveClientMixin<ImageListItem>{
  String _imageUrl = '';
  double _size = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        _imageUrl = widget.imageUrl.replaceAll('https', 'http');
        _size = widget.width;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return _size==0 ? Container() : SizedBox(
      width: _size,
      child: CachedNetworkImage(
        useOldImageOnUrlChange: true,
        imageUrl: _imageUrl,
        fit: BoxFit.cover,
        placeholder: (context, url) {
          return Shimmer(
            gradient: HbColor.shimmerGradient,
            child: Container(width: _size, height: _size, color: HbColor.lightGrey),
          );
        },
        errorWidget: (context, url, error) {
          print(error);
          return Container(
            width: _size,
            height: _size,
            color: HbColor.deepDarkGrey,
          );
        },
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
