import 'dart:async';

import 'package:flutter/material.dart';
import 'package:camera/camera.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final cameras = await availableCameras();

  if (cameras.isEmpty) {
    debugPrint('Kamera tidak ditemukan di perangkat ini.');
    return;
  }

  runApp(
    MaterialApp(
      theme: ThemeData.dark(),
      home: MainScreen(cameras: cameras),
    ),
  );
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key, this.camera, this.cameras = const []});

  final CameraDescription? camera;
  final List<CameraDescription> cameras;

  @override
  MainScreenState createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {
  late List<CameraDescription> _cameras;
  int _selectedCameraIndex = 0;
  late CameraController _controller;
  late Future<void> _initializeControllerFuture;
  bool _isSwitching = false;

  @override
  void initState() {
    super.initState();
    _cameras = widget.cameras.isNotEmpty
        ? widget.cameras
        : (widget.camera != null ? [widget.camera!] : []);

    final frontIndex = _cameras.indexWhere(
      (camera) => camera.lensDirection == CameraLensDirection.front,
    );
    _selectedCameraIndex = frontIndex != -1 ? frontIndex : 0;

    _initCamera();
  }

  void _initCamera() {
    if (_cameras.isEmpty) return;
    _controller = CameraController(
      _cameras[_selectedCameraIndex],
      ResolutionPreset.medium,
    );
    _initializeControllerFuture = _controller.initialize();
  }

  Future<void> _switchCamera() async {
    if (_cameras.length < 2 || _isSwitching) return;
    _isSwitching = true;

    try {
      final currentLens = _cameras[_selectedCameraIndex].lensDirection;
      final targetLens = (currentLens == CameraLensDirection.back)
          ? CameraLensDirection.front
          : CameraLensDirection.back;

      int newIndex = _cameras.indexWhere((c) => c.lensDirection == targetLens);
      if (newIndex == -1) {
        newIndex = (_selectedCameraIndex + 1) % _cameras.length;
      }

      _selectedCameraIndex = newIndex;

      await _controller.dispose();

      if (!mounted) return;

      setState(() {
        _controller = CameraController(
          _cameras[_selectedCameraIndex],
          ResolutionPreset.medium,
        );
        _initializeControllerFuture = _controller.initialize();
      });
      await _initializeControllerFuture;
    } catch (e) {
      debugPrint('Error switching camera: $e');
    } finally {
      _isSwitching = false;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Take a picture')),
      body: FutureBuilder<void>(
        future: _initializeControllerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return Center(child: CameraPreview(_controller));
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.white,
        onPressed: _switchCamera,
        label: const Text(
          'Switch Camera',
          style: TextStyle(color: Colors.black),
        ),
      ),
    );
  }
}
