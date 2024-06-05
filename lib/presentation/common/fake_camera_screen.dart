import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/hair_editor/editor_result_screen.dart';

class FakeCameraScreen extends StatefulWidget {
  static String get routeName => '/fake_camera_screen';

  const FakeCameraScreen({super.key});

  @override
  State<FakeCameraScreen> createState() => _FakeCameraScreenState();
}

class _FakeCameraScreenState extends State<FakeCameraScreen> {
  bool complete = false;

  @override
  void initState() {
    super.initState();
    _startDelay();
  }

  void _startDelay() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      complete = true;
    });
    await Future.delayed(const Duration(seconds: 1));
    if(mounted) context.push(EditorResultScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      top: false,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: complete
            ? Image.asset(
                width: double.infinity,
                height: double.infinity,
                'asset/images/editor/fake_camera_after.webp',
                fit: BoxFit.cover,
              )
            : Image.asset(
                width: double.infinity,
                height: double.infinity,
                'asset/images/editor/fake_camera_before.webp',
                fit: BoxFit.cover,
              ),
      ),
    );
  }
}
