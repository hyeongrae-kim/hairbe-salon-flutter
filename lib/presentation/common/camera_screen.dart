import 'dart:async';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hbsalon/presentation/onboarding/provider/customer_view_model.dart';
import 'package:hbsalon/presentation/onboarding/view/loading_screen.dart';
import 'package:hbsalon/presentation/ui/component/hb_responsive_button.dart';
import 'package:hbsalon/presentation/ui/size/hb_round.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

class CameraScreen extends ConsumerStatefulWidget {
  static String get routeName => '/camera';

  const CameraScreen({super.key});

  @override
  ConsumerState<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends ConsumerState<CameraScreen> with WidgetsBindingObserver {
  List<CameraDescription> _cameras = <CameraDescription>[];
  CameraController? controller;
  double _minAvailableZoom = 1.0;
  double _maxAvailableZoom = 1.0;
  double _currentScale = 1.0;
  double _baseScale = 1.0;

  XFile? _imageFile;

  // Counting pointers (number of user fingers on screen)
  int _pointers = 0;
  CameraDescription? _currentCameraDescription;

  String? _cameraErrorMessage;

  Timer? _throttle;

  void _setLandscapeMode() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  void _setPortraitMode() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    getAvailableCameras();
    _setLandscapeMode();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    if (controller != null) controller!.dispose();
    _throttle?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final CameraController? cameraController = controller;

    // App state changed before we got the chance to initialize.
    if (cameraController == null || !cameraController.value.isInitialized) {
      return;
    }

    if (state == AppLifecycleState.inactive) {
      // focus를 잃었을 때. 가령 앱 사용중 전화가 오거나 system dialog가 나왔을 경우
      cameraController.dispose();
    } else if (state == AppLifecycleState.resumed) {
      // focus를 잃었다가 다시 되찾았을 때
      _initializeCameraController(cameraController.description);
    }
    super.didChangeAppLifecycleState(state);
  }

  @override
  Widget build(BuildContext context) {
    final screenH = MediaQuery.sizeOf(context).height;
    if (_cameraErrorMessage == null) {
      return _cameraPreviewWidget();
    } else {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Container(
            width: screenH / 2,
            height: (screenH / 2) * 3 / 4,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: HbRound.borderRadiusXl,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(),
                  Text(
                    _cameraErrorMessage!,
                    style: const TextStyle(
                      fontSize: 17.0,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  HbResponsiveButton(
                    onTap: () => context.pop(),
                    color: Colors.black,
                    borderRadius: HbRound.borderRadiusL,
                    btnText: '이전으로',
                    btnTextStyle: const TextStyle(
                      fontSize: 17.0,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                    btnSize: 15.0,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }
  }

  Widget _cameraPreviewWidget() {
    final screenH = MediaQuery.sizeOf(context).height;
    final CameraController? cameraController = controller;

    if (cameraController == null || !cameraController.value.isInitialized) {
      return Container(color: Colors.black, width: double.infinity, height: double.infinity);
    } else {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            if (_imageFile == null)
              Listener(
                  onPointerDown: (_) => _pointers++,
                  onPointerUp: (_) => _pointers--,
                  child: Center(
                    child: CameraPreview(controller!, child: LayoutBuilder(
                      builder: (BuildContext context, BoxConstraints constraints) {
                        return GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onScaleStart: _handleScaleStart,
                          onScaleUpdate: _handleScaleUpdate,
                        );
                      },
                    )),
                  )),
            if (_imageFile == null) Positioned(right: 20, bottom: 0, top: 0, child: _controlBar()),
            if (_imageFile == null)
              Center(
                  child: Container(
                height: screenH / 1.75,
                width: screenH / 2.25,
                decoration: const ShapeDecoration(
                  shape: OvalBorder(side: BorderSide(color: Colors.white, width: 8.0)),
                  color: Colors.transparent,
                ),
              )),
            if (_imageFile != null) Center(child: _resultImage()),
            if (_imageFile != null) Positioned(bottom: 0, left: 0, right: 0, child: _resultImageControlBar()),
          ],
        ),
      );
    }
  }

  Widget _resultImage() {
    if (controller!.description.lensDirection == CameraLensDirection.front) {
      return Transform(
        alignment: Alignment.center,
        transform: Matrix4.rotationY(3.14),
        child: Image.file(
          File(_imageFile!.path),
          fit: BoxFit.cover,
        ),
      );
    } else {
      return Image.file(
        File(_imageFile!.path),
        fit: BoxFit.cover,
      );
    }
  }

  Widget _resultImageControlBar() {
    return Container(
      color: Colors.black.withOpacity(0.5),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () {
                _imageFile = null;
                setState(() {});
              },
              child: Text('다시찍기', style: HbTypos.cameraTextBtn),
            ),
            GestureDetector(
              onTap: () async {
                // 사진 생성 요청 및 대기화면으로 이동
                if(_throttle != null && _throttle!.isActive) return;
                confirmPhoto();

                _throttle = Timer(const Duration(milliseconds: 2000), () {
                  _throttle?.cancel();
                  _throttle == null;
                });
              },
              child: Text('확인', style: HbTypos.cameraTextBtn),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> confirmPhoto() async {
    bool selfie = _currentCameraDescription!.lensDirection == CameraLensDirection.front;
    await ref.read(customerViewModelProvider.notifier).addUserPhoto(File(_imageFile!.path), selfie);

    _setPortraitMode();
    if(mounted){
      context.pop();
      context.push(LoadingScreen.routeName);
    }
  }

  Widget _controlBar() {
    FlashMode? flashMode = controller?.value.flashMode;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: () async {
                  if (controller == null) return;
                  if (flashMode == FlashMode.always) {
                    await controller!.setFlashMode(FlashMode.off);
                  } else if (flashMode == FlashMode.off) {
                    await controller!.setFlashMode(FlashMode.auto);
                  } else if (flashMode == FlashMode.auto) {
                    await controller!.setFlashMode(FlashMode.always);
                  }
                  setState(() {});
                },
                child: Container(
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.3), shape: BoxShape.circle),
                  width: 45.0,
                  height: 45.0,
                  child: Icon(
                    flashMode == FlashMode.auto
                        ? Icons.flash_auto_rounded
                        : flashMode == FlashMode.off
                            ? Icons.flash_off_rounded
                            : Icons.flash_on_rounded,
                    color: Colors.white,
                    size: 22.0,
                  ),
                ),
              ),
              const SizedBox(height: 15.0),
              GestureDetector(
                onTap: _rotateCamera,
                child: Container(
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.3), shape: BoxShape.circle),
                  width: 45.0,
                  height: 45.0,
                  child: const Icon(Icons.flip_camera_android_rounded, color: Colors.white, size: 22.0),
                ),
              ),
              const SizedBox(height: 30.0),
            ],
          ),
        ),
        GestureDetector(
          onTap: _takePhoto,
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 5.0),
                ),
                width: 70.0,
                height: 70.0,
              ),
              Positioned.fill(
                child: Center(
                  child: Container(
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    width: 55.0,
                    height: 55.0,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: () {
                  context.pop();
                },
                child: Text('취소', style: HbTypos.cameraTextBtn),
              ),
              const SizedBox(height: 30.0),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> getAvailableCameras() async {
    await availableCameras().then((value) {
      _cameras = value;
      if (_cameras.isEmpty) {
        /// Todo: log Error and show Error dialog
        _cameraErrorMessage = '사용 가능한 카메라가 없습니다.';
        Future.microtask(() => setState(() {}));
        return;
      } else if (_cameras.length == 1) {
        _currentCameraDescription = _cameras[0];
      } else {
        for (final cd in _cameras) {
          if (cd.lensDirection == CameraLensDirection.front) _currentCameraDescription = cd;
        }
        _currentCameraDescription ??= _cameras[0];
      }
      _initializeCameraController(_currentCameraDescription!);
    }).catchError((Object e) {
      /// Todo: log Error and show Error dialog
      _cameraErrorMessage = '카메라 초기화 중 에러가 발생했습니다.';
      Future.microtask(() => setState(() {}));
    });
  }

  void _handleScaleStart(ScaleStartDetails details) {
    _baseScale = _currentScale;
  }

  Future<void> _handleScaleUpdate(ScaleUpdateDetails details) async {
    // When there are not exactly two fingers on screen don't scale
    if (controller == null || _pointers != 2) {
      return;
    }
    _currentScale = (_baseScale * details.scale).clamp(_minAvailableZoom, _maxAvailableZoom);

    await controller!.setZoomLevel(_currentScale);
  }

  void showInSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _initializeCameraController(CameraDescription cameraDescription) async {
    final CameraController cameraController = CameraController(
      cameraDescription,
      ResolutionPreset.max,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );

    controller = cameraController;

    // If the controller is updated then update the UI.
    cameraController.addListener(() {
      if (mounted) setState(() {});
      if (cameraController.value.hasError) {
        showInSnackBar('Camera error: ${cameraController.value.errorDescription}');
        _cameraErrorMessage = cameraController.value.errorDescription;
        Future.microtask(() => setState(() {}));
      }
    });

    try {
      await cameraController.initialize();
      await Future.wait(<Future<Object?>>[
        cameraController.getMaxZoomLevel().then((double value) => _maxAvailableZoom = value),
        cameraController.getMinZoomLevel().then((double value) => _minAvailableZoom = value),
      ]);
    } on CameraException catch (e) {
      switch (e.code) {
        case 'CameraAccessDenied':
          _cameraErrorMessage = '카메라 접근 권한이\n거부되었습니다.';
          Future.microtask(() => setState(() {}));
        case 'CameraAccessDeniedWithoutPrompt':
          // iOS only
          _cameraErrorMessage = '카메라 접근 권한이\n거부되었습니다.';
          Future.microtask(() => setState(() {}));
        case 'CameraAccessRestricted':
          // iOS only
          _cameraErrorMessage = '카메라 접근이 제한되었습니다.';
          Future.microtask(() => setState(() {}));
        default:
          _cameraErrorMessage = '카메라 초기화 중\n에러가 발생하였습니다.';
          Future.microtask(() => setState(() {}));
          break;
      }
    }

    if (mounted) setState(() {});
  }

  Future<void> _takePhoto() async {
    if (controller == null || controller!.value.isTakingPicture) return;
    _imageFile = await controller!.takePicture();

    if (mounted) setState(() {});
  }

  Future<void> _rotateCamera() async {
    if (_cameras.length == 1) return;
    CameraDescription? temp;
    if (_currentCameraDescription!.lensDirection == CameraLensDirection.front) {
      for (final cd in _cameras) {
        if (cd.lensDirection == CameraLensDirection.back) temp = cd;
      }
      if (temp == null) return;
    } else {
      for (final cd in _cameras) {
        if (cd.lensDirection == CameraLensDirection.front) temp = cd;
      }
      if (temp == null) return;
    }
    _currentCameraDescription = temp;
    await _initializeCameraController(_currentCameraDescription!);
  }

  void _showCameraException(CameraException e) {
    /// Todo: Log Error
    showInSnackBar('Error: ${e.code}\n${e.description}');
  }
}
