import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class CameraView extends StatefulWidget {
  final CameraDescription? camera;
  final String? savedImagePath;
  final VoidCallback? onRetry;

  const CameraView({super.key, this.camera, this.savedImagePath, this.onRetry});

  @override
  State<CameraView> createState() => CameraViewState();
}

class CameraViewState extends State<CameraView> {
  CameraController? _controller;
  bool _isInitialized = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  @override
  void didUpdateWidget(CameraView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.camera != oldWidget.camera) {
      _initializeCamera();
    }
  }

  Future<void> _initializeCamera() async {
    if (widget.camera == null) return;

    // Dispose previous controller
    await _controller?.dispose();

    // Try initializing with different resolutions
    final presets = [
      ResolutionPreset.medium,
      ResolutionPreset.high,
      ResolutionPreset.low,
    ];

    for (final preset in presets) {
      if (mounted) {
        setState(() {
          _error = null;
          _isInitialized = false;
        });
      }

      CameraController? controller;
      try {
        controller = CameraController(
          widget.camera!,
          preset,
          enableAudio: false,
        );

        await controller.initialize();

        if (mounted) {
          setState(() {
            _controller = controller;
            _isInitialized = true;
          });
          return; // Success
        } else {
          await controller.dispose();
        }
      } catch (e) {
        print("Failed to initialize with $preset: $e");
        await controller?.dispose(); // Dispose failed controller

        if (presets.last == preset) {
          // Only show error if all retries failed
          if (mounted) {
            setState(() {
              _error = 'Camera error: $e';
            });
          }
        }
      }
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  CameraController? get controller => _controller;

  @override
  Widget build(BuildContext context) {
    if (widget.savedImagePath != null && widget.savedImagePath!.isNotEmpty) {
      final file = File(widget.savedImagePath!);
      if (file.existsSync()) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              Image.file(
                file,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    "CAPTURED",
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ),
            ],
          ),
        );
      } else {
        return Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.broken_image, color: Colors.grey),
              const SizedBox(height: 8),
              const Text(
                "Image not found",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        );
      }
    }

    if (widget.camera == null) {
      return Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.videocam_off, color: Colors.grey),
            SizedBox(height: 8),
            Text("No Camera Found", style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    if (_error != null) {
      return Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, color: Colors.red),
            const SizedBox(height: 8),
            Text(
              _error ?? "Camera Error",
              style: const TextStyle(color: Colors.red),
              textAlign: TextAlign.center,
            ),
            if (widget.onRetry != null) ...[
              const SizedBox(height: 8),
              TextButton(onPressed: widget.onRetry, child: const Text("Retry")),
            ],
          ],
        ),
      );
    }

    if (!_isInitialized || _controller == null) {
      return Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: AspectRatio(
        aspectRatio: _controller!.value.aspectRatio,
        child: CameraPreview(_controller!),
      ),
    );
  }
}
