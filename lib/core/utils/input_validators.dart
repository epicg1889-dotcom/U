class InputValidators {
  static bool hasText(String value) => value.trim().isNotEmpty;

  static bool isSupportedInputType(String type) {
    const supported = {'text', 'image', 'pdf', 'docx', 'txt'};
    return supported.contains(type);
  }
}
