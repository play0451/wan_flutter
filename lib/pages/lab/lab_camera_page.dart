import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:camera/camera.dart';

class LabCameraPage extends ConsumerStatefulWidget {
  const LabCameraPage({super.key});

  @override
  ConsumerState createState() => _LabCameraPageState();
}

class _LabCameraPageState extends ConsumerState<LabCameraPage> {
  bool _hasPermission = false;
  late CameraController _controller;

  @override
  void initState() {
    super.initState();
    checkPermission();
  }

  void checkPermission() async {
    if (await Permission.camera.status == PermissionStatus.granted) {
      _hasPermission = true;
      _initCamera();
    } else {
      await Permission.camera.onDeniedCallback(() {
        _hasPermission = false;
        if (!mounted) {
          return;
        }
        setState(() {});
      }).onGrantedCallback(() {
        _hasPermission = true;
        _initCamera();
      }).request();
    }
  }

  void _initCamera() async {
    List<CameraDescription> cameras = await availableCameras();
    _controller = CameraController(cameras[0], ResolutionPreset.max);
    _controller.initialize().then((_) {
      if (!mounted) {
        return;
      }
      setState(() {});
    }).catchError((Object e) {
      if (e is CameraException) {
        switch (e.code) {
          case 'CameraAccessDenied':
            // Handle access errors here.
            break;
          default:
            // Handle other errors here.
            break;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget body;
    if (!_hasPermission) {
      body = Container(
        alignment: Alignment.center,
        child: const Text("没有授予相机权限"),
      );
    } else if (_controller.value.isInitialized) {
      body = CameraPreview(_controller);
    } else {
      body = Container();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("相机"),
      ),
      body: SafeArea(
        child: body,
      ),
    );
  }
}
