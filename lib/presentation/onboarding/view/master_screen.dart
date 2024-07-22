import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/onboarding/view/designer_change_screen.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/component/hb_responsive_button.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';
import 'package:hbsalon/presentation/ui/size/hb_size.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

class MasterScreen extends StatefulWidget {
  static String get routeName => '/master_screen';

  const MasterScreen({super.key});

  @override
  State<MasterScreen> createState() => _MasterScreenState();
}

class _MasterScreenState extends State<MasterScreen> {
  final TextEditingController _controller = TextEditingController();
  String _inputValue = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: (){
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
              const Text('비밀번호를 입력해주세요.', style: TextStyle(color: Colors.white, fontSize: 20.0, fontWeight: FontWeight.w600)),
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
                  onSubmitted: (value){
                    if(_inputValue == 853534.toString()){
                      context.pop();
                      context.push(DesignerChangeScreen.routeName);
                    }
                  },
                ),
              ),
              const SizedBox(height: 10.0),
              Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenW / 4),
                  child: HbResponsiveButton(
                    onTap: () async {
                      if(_inputValue == 853534.toString()){
                        context.pop();
                        context.push(DesignerChangeScreen.routeName);
                      }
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
}
