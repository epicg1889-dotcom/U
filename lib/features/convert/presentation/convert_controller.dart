import 'package:flutter/foundation.dart';

import '../data/conversion_api_service.dart';
import '../domain/conversion_models.dart';

class ConvertController extends ChangeNotifier {
  ConvertController({ConversionApiService? apiService})
      : _apiService = apiService ?? ConversionApiService();

  final ConversionApiService _apiService;

  bool isLoading = false;
  String errorMessage = '';
  ConversionResult? result;

  Future<void> convert(ConversionRequest request) async {
    isLoading = true;
    errorMessage = '';
    notifyListeners();

    try {
      if (request.inputType == InputType.text) {
        result = await _apiService.convertText(request);
      } else {
        result = await _apiService.convertFile(request);
      }
    } catch (error) {
      errorMessage = 'Conversion failed: $error';
      result = null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
