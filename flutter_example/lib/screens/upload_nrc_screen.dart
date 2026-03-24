import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../widgets/image_picker_tile.dart';

class UploadNrcScreen extends StatefulWidget {
  const UploadNrcScreen({
    super.key,
    required this.onComplete,
  });

  final void Function(File portrait, File nrcFront, File nrcBack) onComplete;

  @override
  State<UploadNrcScreen> createState() => _UploadNrcScreenState();
}

class _UploadNrcScreenState extends State<UploadNrcScreen> {
  final picker = ImagePicker();

  File? portrait;
  File? nrcFront;
  File? nrcBack;

  Future<void> _pickImage(String field) async {
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image == null) return;

    setState(() {
      final file = File(image.path);
      if (field == 'portrait') portrait = file;
      if (field == 'nrcFront') nrcFront = file;
      if (field == 'nrcBack') nrcBack = file;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isReady = portrait != null && nrcFront != null && nrcBack != null;

    return Scaffold(
      appBar: AppBar(title: const Text('Upload NRC Images')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ImagePickerTile(title: 'Portrait', file: portrait, onTap: () => _pickImage('portrait')),
            const SizedBox(height: 12),
            ImagePickerTile(title: 'NRC Front', file: nrcFront, onTap: () => _pickImage('nrcFront')),
            const SizedBox(height: 12),
            ImagePickerTile(title: 'NRC Back', file: nrcBack, onTap: () => _pickImage('nrcBack')),
            const Spacer(),
            FilledButton(
              onPressed: isReady ? () => widget.onComplete(portrait!, nrcFront!, nrcBack!) : null,
              child: const Text('Continue'),
            )
          ],
        ),
      ),
    );
  }
}
