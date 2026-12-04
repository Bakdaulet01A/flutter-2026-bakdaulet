import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _picker = ImagePicker();
  final _prefs = SharedPreferencesAsync();

  String? _photoPath;

  @override
  void initState() {
    super.initState();
    _loadPhoto();
  }

  Future<void> _loadPhoto() async {
    final path = await _prefs.getString('avatarPath');

    if (!mounted) {
      return;
    }

    setState(() {
      _photoPath = path;
    });
  }

  Future<void> _savePickedPhoto(XFile picked) async {
    final dir = await getApplicationDocumentsDirectory();
    final savedFile = File('${dir.path}/avatar.jpg');

    await File(picked.path).copy(savedFile.path);
    await _prefs.setString('avatarPath', savedFile.path);

    if (!mounted) {
      return;
    }

    setState(() {
      _photoPath = savedFile.path;
    });
  }

  Future<void> _choosePhoto() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      imageQuality: 85,
    );

    if (picked == null) {
      return;
    }

    await _savePickedPhoto(picked);
  }

  Future<void> _takePhoto() async {
    final status = await Permission.camera.request();

    if (!mounted) {
      return;
    }

    switch (status) {
      case PermissionStatus.granted:
        final picked = await _picker.pickImage(
          source: ImageSource.camera,
          maxWidth: 1024,
          imageQuality: 85,
        );

        if (picked == null) {
          return;
        }

        await _savePickedPhoto(picked);

      case PermissionStatus.denied:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Camera permission was denied.')),
        );

      case PermissionStatus.permanentlyDenied:
        await showDialog<void>(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text('Camera permission'),
              content: const Text(
                'Camera permission is permanently denied. Open settings to enable it.',
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () async {
                    Navigator.of(context).pop();
                    await openAppSettings();
                  },
                  child: const Text('Open settings'),
                ),
              ],
            );
          },
        );

      case PermissionStatus.restricted:
      case PermissionStatus.limited:
      case PermissionStatus.provisional:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Camera permission is not available.')),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final path = _photoPath;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 60,
                backgroundImage: path == null ? null : FileImage(File(path)),
                child: path == null
                    ? const Text('U', style: TextStyle(fontSize: 40))
                    : null,
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _choosePhoto,
                child: const Text('Choose photo'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: _takePhoto,
                child: const Text('Take photo'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
