import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/data/dto/designer/designer_info_dto.dart';
import 'package:hbsalon/presentation/error_screen.dart';
import 'package:hbsalon/presentation/onboarding/provider/register_device_state_provider.dart';
import 'package:hbsalon/presentation/onboarding/view/landing_screen.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/component/hb_responsive_button.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';
import 'package:hbsalon/presentation/ui/size/hb_size.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

class RegisterDeviceScreen extends ConsumerStatefulWidget {
  static String get routeName => '/register_device_screen';

  const RegisterDeviceScreen({super.key});

  @override
  ConsumerState<RegisterDeviceScreen> createState() => _RegisterDeviceScreenState();
}

class _RegisterDeviceScreenState extends ConsumerState<RegisterDeviceScreen> {
  final TextEditingController _controller = TextEditingController();
  String _inputValue = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final deviceState = ref.watch(registerDeviceStateProvider);

    switch(deviceState){
      case AsyncData(:final value):
        return _view(value);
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

  Widget _view(List<DesignerInfoDto> designerList){
    final screenW = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: null,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text('디자이너 번호를 입력해주세요.', style: TextStyle(color: Colors.white, fontSize: 20.0, fontWeight: FontWeight.w600)),
              const SizedBox(height: 15.0),
              ...designerList.map((e) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 5.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      e.name,
                      style: const TextStyle(color: Colors.white, fontSize: 13.0),
                    ),
                    const SizedBox(width: 10.0),
                    Text(
                      e.id.toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 13.0),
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
                    await _handleSubmitted();
                  },
                ),
              ),
              const SizedBox(height: 10.0),
              Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenW / 4),
                  child: HbResponsiveButton(
                    onTap: () async {
                      await _handleSubmitted();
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

  Future<void> _handleSubmitted() async {
    try{
      final int designerId = int.parse(_inputValue);
      await ref.read(registerDeviceStateProvider.notifier).register(designerId);
      if(mounted) context.push(LandingScreen.routeName);
    } catch(e){
      if(mounted) context.push(ErrorScreen.routeName);
    }
  }
}
