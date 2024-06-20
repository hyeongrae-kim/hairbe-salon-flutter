import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class CameraScreen extends StatefulWidget {
  static String get routeName => '/camera';

  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> with WidgetsBindingObserver {
  List<CameraDescription> _cameras = <CameraDescription>[];
  CameraController? controller;
  double _minAvailableZoom = 1.0;
  double _maxAvailableZoom = 1.0;
  double _currentScale = 1.0;
  double _baseScale = 1.0;

  // Counting pointers (number of user fingers on screen)
  int _pointers = 0;
  CameraDescription? _currentCameraDescription;

  bool _showFlashMenu = false;
  String? _cameraErrorMessage;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    getAvailableCameras();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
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
    return _cameraPreviewWidget();
  }

  Widget _cameraPreviewWidget() {
    final CameraController? cameraController = controller;

    if (cameraController == null || !cameraController.value.isInitialized) {
      return Container(color: Colors.black, width: double.infinity, height: double.infinity);
    } else {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            Positioned.fill(
                child: Listener(
                    onPointerDown: (_) => _pointers++,
                    onPointerUp: (_) => _pointers--,
                    child: CameraPreview(controller!, child: LayoutBuilder(builder: (BuildContext context, BoxConstraints constraints) {
                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onScaleStart: _handleScaleStart,
                        onScaleUpdate: _handleScaleUpdate,
                      );
                    })))),
            Positioned(right: 20, bottom: 0, top: 0, child: _controlBar()),
          ],
        ),
      );
    }
  }

  Widget _controlBar() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  width: 45.0,
                  height: 45.0,
                  child: const Icon(Icons.flash_on_rounded, color: Colors.white, size: 25.0),
                ),
              ),
              const SizedBox(height: 10.0),
              GestureDetector(
                onTap: _rotateCamera,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  width: 45.0,
                  height: 45.0,
                  child: const Icon(Icons.flip_camera_android_rounded, color: Colors.white, size: 25.0),
                ),
              ),
              const SizedBox(height: 30.0),
            ],
          ),
        ),
        Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 5.0),
              ),
              width: 80.0,
              height: 80.0,
            ),
            Positioned.fill(
              child: Center(
                child: Container(
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  width: 65.0,
                  height: 65.0,
                ),
              ),
            ),
          ],
        ),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text('취소' , style: TextStyle(
                color: Colors.black,
                fontSize: 20.0,
                fontWeight: FontWeight.w500,
              ),),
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
        showInSnackBar('Camera error ${cameraController.value.errorDescription}');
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
          showInSnackBar('You have denied camera access.');
          _cameraErrorMessage = '카메라 접근 권한이 거부되었습니다.';
          Future.microtask(() => setState(() {}));
        case 'CameraAccessDeniedWithoutPrompt':
          // iOS only
          showInSnackBar('Please go to Settings app to enable camera access.');
          _cameraErrorMessage = '카메라 접근 권한이 거부되었습니다.';
          Future.microtask(() => setState(() {}));
        case 'CameraAccessRestricted':
          // iOS only
          showInSnackBar('Camera access is restricted.');
          _cameraErrorMessage = '카메라 접근이 제한되었습니다.';
          Future.microtask(() => setState(() {}));
        case 'AudioAccessDenied':
          showInSnackBar('You have denied audio access.');
        case 'AudioAccessDeniedWithoutPrompt':
          // iOS only
          showInSnackBar('Please go to Settings app to enable audio access.');
        case 'AudioAccessRestricted':
          // iOS only
          showInSnackBar('Audio access is restricted.');
        default:
          _showCameraException(e);
          _cameraErrorMessage = '카메라 초기화 중 에러가 발생하였습니다.';
          Future.microtask(() => setState(() {}));
          break;
      }
    }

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
