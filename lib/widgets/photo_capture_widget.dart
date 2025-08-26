import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class PhotoCaptureWidget extends StatefulWidget {
  final Function(File image) onImagePicked;
  final File? initialImage;
  final String labelText;

  const PhotoCaptureWidget({
    Key? key,
    required this.onImagePicked,
    this.initialImage,
    this.labelText = "Capture Photo",
  }) : super(key: key);

  @override
  State<PhotoCaptureWidget> createState() => _PhotoCaptureWidgetState();
}

class _PhotoCaptureWidgetState extends State<PhotoCaptureWidget> {
  File? _image;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _image = widget.initialImage;
  }

  Future<void> _requestAndCapture() async {
    var status = await Permission.camera.request();
    if (status.isGranted) {
      final pickedFile = await _picker.pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: CameraDevice.front,
      );
      if (pickedFile != null) {
        setState(() => _image = File(pickedFile.path));
      }
    } else if (status.isPermanentlyDenied) {
      openAppSettings();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Camera permission denied")),
      );
    }
  }

  void _confirmPhoto() {
    if (_image != null) {
      widget.onImagePicked(_image!);
    }
  }

  void _retake() {
    setState(() => _image = null);
    _requestAndCapture();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: _requestAndCapture,
          child: Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              shape: BoxShape.circle,
              image: _image != null
                  ? DecorationImage(
                      image: FileImage(_image!),
                      fit: BoxFit.cover,
                    )
                  : null,
            ),
            child: _image == null
                ? const Icon(Icons.camera_alt, size: 50, color: Colors.black54)
                : null,
          ),
        ),
        const SizedBox(height: 10),
        Text(widget.labelText, style: const TextStyle(fontSize: 16)),
        if (_image != null) ...[
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: _retake,
                icon: const Icon(Icons.refresh),
                label: const Text("Retake"),
              ),
              const SizedBox(width: 20),
              ElevatedButton.icon(
                onPressed: _confirmPhoto,
                icon: const Icon(Icons.check_circle),
                label: const Text("Use Photo"),
              ),
            ],
          ),
        ]
      ],
    );
  }
}
