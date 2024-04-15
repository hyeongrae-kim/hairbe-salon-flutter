import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/hair_editor/editor_model_select_screen.dart';
import 'package:hbsalon/presentation/home/component/custom_switch.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

class HomeScreen extends ConsumerStatefulWidget {
  static String get routeName => '/';

  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final screenH = MediaQuery.sizeOf(context).height;
    return Scaffold(
      appBar: null,
      body: Stack(
        children: [
          Container(
            height: screenH / 2,
            color: const Color(0xFFC2BEB6),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: Column(
              children: [
                _header(),
                const Divider(
                  thickness: 1,
                  color: Colors.black,
                ),
                _title(),
                _body(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _header() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(
          Icons.settings,
        ),
        CustomSwitch(),
      ],
    );
  }

  Widget _title() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '남들과 다른 한끗,',
              style: HbTypos.homeSubTitle,
              textAlign: TextAlign.left,
            ),
            const SizedBox(height: 10.0),
            Text(
              'Proof\nHairRoom',
              style: HbTypos.homeTitle,
              textAlign: TextAlign.left,
            ),
          ],
        ),
      ),
    );
  }

  Widget _body() {
    return Expanded(
      child: Column(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: (){
                context.push(EditorModelSelectScreen.routeName);
              },
              child: Container(
                color: Colors.grey,
                width: double.infinity,
              ),
            ),
          ),
          const SizedBox(height: 10.0),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(width: 10.0),
                Expanded(
                  child: Container(
                    color: Colors.grey,
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
