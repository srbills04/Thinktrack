import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../providers/app_state.dart';

/// Pantalla con un formulario para registrar una nueva operación.
class TradeEntryScreen extends StatefulWidget {
  const TradeEntryScreen({super.key});

  @override
  State<TradeEntryScreen> createState() => _TradeEntryScreenState();
}

class _TradeEntryScreenState extends State<TradeEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _instrumentCtrl = TextEditingController();
  final _entryCtrl = TextEditingController();
  final _exitCtrl = TextEditingController();
  final _sizeCtrl = TextEditingController();
  final _rrCtrl = TextEditingController();
  final _emotionBeforeCtrl = TextEditingController();
  final _emotionDuringCtrl = TextEditingController();
  final _emotionAfterCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  File? _image;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _image = File(picked.path));
    }
  }

  @override
  void dispose() {
    _instrumentCtrl.dispose();
    _entryCtrl.dispose();
    _exitCtrl.dispose();
    _sizeCtrl.dispose();
    _rrCtrl.dispose();
    _emotionBeforeCtrl.dispose();
    _emotionDuringCtrl.dispose();
    _emotionAfterCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Log Trade')),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextFormField(
                controller: _instrumentCtrl,
                decoration: const InputDecoration(labelText: 'Instrument'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _entryCtrl,
                decoration: const InputDecoration(labelText: 'Entry Price'),
                keyboardType: TextInputType.number,
                validator: (v) => double.tryParse(v!) == null ? 'Number required' : null,
              ),
              TextFormField(
                controller: _exitCtrl,
                decoration: const InputDecoration(labelText: 'Exit Price'),
                keyboardType: TextInputType.number,
                validator: (v) => double.tryParse(v!) == null ? 'Number required' : null,
              ),
              TextFormField(
                controller: _sizeCtrl,
                decoration: const InputDecoration(labelText: 'Position Size'),
                keyboardType: TextInputType.number,
                validator: (v) => double.tryParse(v!) == null ? 'Number required' : null,
              ),
              TextFormField(
                controller: _rrCtrl,
                decoration: const InputDecoration(labelText: 'R/R Ratio'),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: _emotionBeforeCtrl,
                decoration: const InputDecoration(labelText: 'Emotion Before'),
              ),
              TextFormField(
                controller: _emotionDuringCtrl,
                decoration: const InputDecoration(labelText: 'Emotion During'),
              ),
              TextFormField(
                controller: _emotionAfterCtrl,
                decoration: const InputDecoration(labelText: 'Emotion After'),
              ),
              TextFormField(
                controller: _notesCtrl,
                decoration: const InputDecoration(labelText: 'Notes'),
                maxLines: 3,
              ),
              const SizedBox(height: 8),
              if (_image != null)
                Image.file(_image!, height: 100),
              TextButton.icon(
                onPressed: _pickImage,
                icon: const Icon(Icons.image),
                label: const Text('Add Screenshot'),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final app = context.read<AppState>();
                    final trade = app.createTrade(
                      instrument: _instrumentCtrl.text,
                      entryPrice: double.parse(_entryCtrl.text),
                      exitPrice: double.parse(_exitCtrl.text),
                      positionSize: double.parse(_sizeCtrl.text),
                      rr: double.tryParse(_rrCtrl.text),
                      emotionBefore: _emotionBeforeCtrl.text,
                      emotionDuring: _emotionDuringCtrl.text,
                      emotionAfter: _emotionAfterCtrl.text,
                      notes: _notesCtrl.text,
                      imagePath: _image?.path,
                    );
                    app.addTrade(trade);
                    context.go('/');
                  }
                },
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
