import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../../../../shared/widgets/primary_button.dart';
import '../domain/conversion_models.dart';
import 'convert_controller.dart';

class ConvertPage extends StatefulWidget {
  const ConvertPage({super.key});

  @override
  State<ConvertPage> createState() => _ConvertPageState();
}

class _ConvertPageState extends State<ConvertPage> {
  final _controller = ConvertController();
  final _textController = TextEditingController();

  InputType _selectedType = InputType.text;
  String? _selectedFilePath;

  @override
  void dispose() {
    _controller.dispose();
    _textController.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(withData: false);
    if (result == null || result.files.single.path == null) return;

    setState(() {
      _selectedFilePath = result.files.single.path;
    });
  }

  Future<void> _convert() async {
    final request = ConversionRequest(
      inputType: _selectedType,
      text: _selectedType == InputType.text ? _textController.text : null,
      filePath: _selectedType == InputType.text ? null : _selectedFilePath,
      sourceLanguage: 'auto',
    );

    await _controller.convert(request);
    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final result = _controller.result;

    return Scaffold(
      appBar: AppBar(title: const Text('KrutiDev 010 Converter')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DropdownButton<InputType>(
              value: _selectedType,
              items: InputType.values
                  .map(
                    (type) => DropdownMenuItem(
                      value: type,
                      child: Text(type.name.toUpperCase()),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value == null) return;
                setState(() {
                  _selectedType = value;
                });
              },
            ),
            const SizedBox(height: 12),
            if (_selectedType == InputType.text)
              TextField(
                controller: _textController,
                maxLines: 5,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter or paste text',
                ),
              )
            else
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PrimaryButton(label: 'Pick File', onPressed: _pickFile),
                  const SizedBox(height: 8),
                  Text(_selectedFilePath ?? 'No file selected'),
                ],
              ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: _controller.isLoading ? 'Converting...' : 'Convert to KrutiDev 010',
              onPressed: _controller.isLoading ? null : _convert,
            ),
            const SizedBox(height: 20),
            if (_controller.errorMessage.isNotEmpty)
              Text(
                _controller.errorMessage,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            if (result != null) ...[
              const Text('Unicode Hindi:'),
              SelectableText(result.unicodeHindi),
              const SizedBox(height: 12),
              const Text('KrutiDev 010:'),
              SelectableText(result.krutiDev010),
            ],
          ],
        ),
      ),
    );
  }
}
