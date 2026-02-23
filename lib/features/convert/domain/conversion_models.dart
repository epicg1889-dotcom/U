enum InputType { text, image, pdf, docx, txt }

class ConversionRequest {
  const ConversionRequest({
    required this.inputType,
    this.text,
    this.filePath,
    this.sourceLanguage,
  });

  final InputType inputType;
  final String? text;
  final String? filePath;
  final String? sourceLanguage;
}

class ConversionResult {
  const ConversionResult({
    required this.unicodeHindi,
    required this.krutiDev010,
  });

  final String unicodeHindi;
  final String krutiDev010;
}
