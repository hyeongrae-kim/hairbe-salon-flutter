// import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:hbsalon/presentation/onboarding/provider/customer_view_model.dart';
// import 'package:hbsalon/presentation/ui/component/hb_header.dart';
// import 'package:hbsalon/presentation/ui/size/hb_round.dart';
//
// import '../ui/color/hb_color.dart';
// import '../ui/component/hb_responsive_button.dart';

class TestScreen extends StatefulWidget {
  static String get routeName => '/test_screen';

  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  String token = '대기';

  @override
  Widget build(BuildContext context) {
    return _detailView();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ini();
  }

  void ini() async {
    String? tok = await FirebaseMessaging.instance.getToken() ;
    if(tok!=null){
      setState(() {
        token = tok;
      });
    }
  }

  Widget _detailView() {
    // const bool generated = false;
    // const String guide = ' 한 내 모습을 생성했어요';
    // const String buttonName = ' 내 사진 생성해보기';


    return Scaffold(
      body: Center(child: Text(token, style: const TextStyle(color: Colors.black, fontSize: 15.0),)),);
    // return Scaffold(
    //   body: Column(
    //     children: [
    //       HbHeader(title: 'sample'),
    //       Expanded(
    //         child: CustomScrollView(
    //           slivers: [
    //             _button(buttonName),
    //             _listDivider(),
    //             const SliverToBoxAdapter(
    //               child: Padding(
    //                 padding: EdgeInsets.only(right: 24.0, left: 24.0, bottom: 20.0),
    //                 child: Text(
    //                   '다양한 스타일을 확인해보세요',
    //                   style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600),
    //                 ),
    //               ),
    //             ),
    //             _designerPhotoGridView(),
    //             const SliverToBoxAdapter(child: SizedBox(height: 100.0)),
    //           ],
    //         ),
    //       ),
    //     ],
    //   ),
    // );
  }
}
