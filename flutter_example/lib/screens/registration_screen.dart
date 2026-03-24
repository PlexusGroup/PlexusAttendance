import 'dart:io';

import 'package:flutter/material.dart';

import '../models/digital_id.dart';
import '../services/api_service.dart';
import 'digital_id_screen.dart';
import 'upload_nrc_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key, required this.apiService});

  final ApiService apiService;

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _nrcCtrl = TextEditingController();
  final _dobCtrl = TextEditingController();

  bool _loading = false;

  Future<void> _openUploadAndRegister() async {
    if (!_formKey.currentState!.validate()) return;

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => UploadNrcScreen(
          onComplete: (File portrait, File nrcFront, File nrcBack) async {
            setState(() => _loading = true);
            try {
              final DigitalId digitalId = await widget.apiService.registerCitizen(
                name: _nameCtrl.text.trim(),
                nrc: _nrcCtrl.text.trim(),
                dateOfBirth: _dobCtrl.text.trim(),
                portrait: portrait,
                nrcFront: nrcFront,
                nrcBack: nrcBack,
              );
              if (!mounted) return;
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => DigitalIdScreen(digitalId: digitalId)),
              );
            } catch (e) {
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
            } finally {
              if (mounted) setState(() => _loading = false);
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Citizen Registration')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Full Name'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              TextFormField(
                controller: _nrcCtrl,
                decoration: const InputDecoration(labelText: 'NRC Number'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              TextFormField(
                controller: _dobCtrl,
                decoration: const InputDecoration(labelText: 'Date of Birth (YYYY-MM-DD)'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const Spacer(),
              FilledButton(
                onPressed: _loading ? null : _openUploadAndRegister,
                child: Text(_loading ? 'Submitting...' : 'Next: Upload NRC Images'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
