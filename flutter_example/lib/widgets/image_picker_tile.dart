import 'dart:io';

import 'package:flutter/material.dart';

class ImagePickerTile extends StatelessWidget {
  const ImagePickerTile({
    super.key,
    required this.title,
    required this.file,
    required this.onTap,
  });

  final String title;
  final File? file;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      tileColor: Colors.grey.shade100,
      title: Text(title),
      subtitle: Text(file == null ? 'Tap to upload' : file!.path.split('/').last),
      trailing: const Icon(Icons.upload_file),
      onTap: onTap,
    );
  }
}
