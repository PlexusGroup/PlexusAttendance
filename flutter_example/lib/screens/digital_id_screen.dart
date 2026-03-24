import 'dart:convert';

import 'package:flutter/material.dart';

import '../models/digital_id.dart';

class DigitalIdScreen extends StatelessWidget {
  const DigitalIdScreen({super.key, required this.digitalId});

  final DigitalId digitalId;

  @override
  Widget build(BuildContext context) {
    final qrData = digitalId.qrCode.split(',').last;

    return Scaffold(
      appBar: AppBar(title: const Text('Digital ID')),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(backgroundImage: NetworkImage(digitalId.portrait), radius: 45),
                const SizedBox(height: 12),
                Text(digitalId.name, style: Theme.of(context).textTheme.titleLarge),
                Text('NRC: ${digitalId.nrc}'),
                const SizedBox(height: 16),
                Image.memory(base64Decode(qrData), width: 160, height: 160),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
