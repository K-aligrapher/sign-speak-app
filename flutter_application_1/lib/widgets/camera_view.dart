import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class CameraView extends StatefulWidget {
  final bool isRecording;
  final VoidCallback onStart;
  final VoidCallback onStop;

  const CameraView({
    super.key,
    required this.isRecording,
    required this.onStart,
    required this.onStop,
  });

  @override
  State<CameraView> createState() => _CameraViewState();
}

class _CameraViewState extends State<CameraView> {
  CameraController? _controller;
  List<CameraDescription>? _cameras;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    _cameras = await availableCameras();

    _controller = CameraController(
      _cameras!.first,
      ResolutionPreset.medium,
      enableAudio: true,
    );

    await _controller!.initialize();
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.videocam),
            title: const Text("Camera Feed"),
            trailing: widget.isRecording
                ? const Chip(
                    label: Text("Recording"),
                    backgroundColor: Colors.redAccent,
                  )
                : null,
          ),

          // 📷 LIVE CAMERA FEED
          Expanded(
            child: _controller == null || !_controller!.value.isInitialized
                ? const Center(child: CircularProgressIndicator())
                : CameraPreview(_controller!),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: ElevatedButton.icon(
              icon: Icon(widget.isRecording ? Icons.stop : Icons.circle),
              label: Text(
                widget.isRecording ? "Stop Recording" : "Start Recording",
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    widget.isRecording ? Colors.red : Colors.indigo,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
              ),
              onPressed: () async {
                if (widget.isRecording) {
                  await _controller!.stopVideoRecording();
                  widget.onStop();
                } else {
                  await _controller!.startVideoRecording();
                  widget.onStart();
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
