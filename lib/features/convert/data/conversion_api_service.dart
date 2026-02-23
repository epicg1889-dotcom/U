import 'dart:io';

import 'package:dio/dio.dart';

import '../../../core/constants/app_constants.dart';
import '../domain/conversion_models.dart';

class ConversionApiService {
  ConversionApiService({Dio? dio}) : _dio = dio ?? Dio();

  final Dio _dio;

  Future<ConversionResult> convertText(ConversionRequest request) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '${AppConstants.apiBaseUrl}/convert-text',
      data: {
        'text': request.text,
        'sourceLanguage': request.sourceLanguage,
      },
    );

    return ConversionResult(
      unicodeHindi: (response.data?['unicodeHindi'] ?? '') as String,
      krutiDev010: (response.data?['krutidev010'] ?? '') as String,
    );
  }

  Future<ConversionResult> convertFile(ConversionRequest request) async {
    final formData = FormData.fromMap({
      'inputType': request.inputType.name,
      'file': await MultipartFile.fromFile(request.filePath ?? ''),
    });

    final response = await _dio.post<Map<String, dynamic>>(
      '${AppConstants.apiBaseUrl}/convert-file',
      data: formData,
      options: Options(headers: {HttpHeaders.contentTypeHeader: 'multipart/form-data'}),
    );

    return ConversionResult(
      unicodeHindi: (response.data?['unicodeHindi'] ?? '') as String,
      krutiDev010: (response.data?['krutidev010'] ?? '') as String,
    );
  }
}
