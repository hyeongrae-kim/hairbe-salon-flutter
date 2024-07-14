import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/data/dto/designer/designer_info_dto.dart';
import 'package:hbsalon/presentation/error_screen.dart';
import 'package:hbsalon/presentation/onboarding/provider/landing_state_provider.dart';
import 'package:hbsalon/presentation/onboarding/provider/master_state_provider.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/component/hb_responsive_button.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';
import 'package:hbsalon/presentation/ui/size/hb_size.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

class DesignerChangeScreen extends ConsumerStatefulWidget {
  static String get routeName => '/designer_change';

  const DesignerChangeScreen({super.key});

  @override
  ConsumerState<DesignerChangeScreen> createState() => _DesignerChangeScreenState();
}

class _DesignerChangeScreenState extends ConsumerState<DesignerChangeScreen> {
  final TextEditingController _controller = TextEditingController();
  String _inputValue = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final masterState = ref.watch(masterProvider);

    switch (masterState) {
      case AsyncData(:final value):
        return view(value);
      case AsyncError():
        return const ErrorScreen();
      case _:
        return const Scaffold(
          appBar: null,
          backgroundColor: Colors.black,
          body: Center(child: CircularProgressIndicator()),
        );
    }
  }

  Widget view(List<DesignerInfoDto> list) {
    final screenW = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          automaticallyImplyLeading: false,
          leading: GestureDetector(
            onTap: () {
              context.pop();
            },
            child: const Icon(Icons.chevron_left_rounded, color: Colors.white, size: 30.0),
          ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text('디자이너 번호를 입력해주세요.', style: TextStyle(color: Colors.white, fontSize: 20.0, fontWeight: FontWeight.w600)),
              const SizedBox(height: 15.0),
              ...list.map((e) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          e.name,
                          style: const TextStyle(color: Colors.white, fontSize: 15.0),
                        ),
                        const SizedBox(width: 10.0),
                        Text(
                          e.id.toString(),
                          style: const TextStyle(color: Colors.white, fontSize: 15.0),
                        ),
                      ],
                    ),
                  )),
              const SizedBox(height: 15.0),
              SizedBox(
                width: screenW / 2,
                child: TextField(
                  controller: _controller,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: HbRound.borderRadiusL,
                      borderSide: const BorderSide(color: Colors.white, width: 3.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: HbRound.borderRadiusL,
                      borderSide: BorderSide(color: HbColor.primaryColor, width: 3.0),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() => _inputValue = value);
                  },
                  onSubmitted: (value) async {
                    final id = int.parse(_inputValue);
                    await _handleSubmitted(id);
                  },
                ),
              ),
              const SizedBox(height: 10.0),
              Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenW / 4),
                  child: HbResponsiveButton(
                    onTap: () async {
                      final id = int.parse(_inputValue);
                      await _handleSubmitted(id);
                    },
                    btnText: '확인',
                    color: HbColor.primaryColor,
                    borderRadius: HbRound.borderRadiusL,
                    btnTextStyle: HbTypos.btnSmallText.copyWith(color: Colors.white),
                    btnSize: HbSize.btnS.size,
                  )),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleSubmitted(int designerId) async {
    await ref.read(masterProvider.notifier).changeDesigner(designerId);
    ref.read(landingStateProvider.notifier).reload();
    if(mounted) context.pop();
  }
}
