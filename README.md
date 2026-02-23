# KrutiDev 010 Converter (Flutter Starter)

Starter structure for a Flutter app that converts input from text/images/PDF/Word into KrutiDev 010 output.

## What this starter includes
- Clean folder structure (feature-first + shared core).
- Basic UI shell and conversion flow wiring.
- API service layer ready for backend integration.
- File input model for text/image/pdf/docx.

## Suggested architecture
- **Flutter app**: input capture + output display/export.
- **Backend API**: OCR, document parsing, translation (if needed), Unicode-Hindi to KrutiDev conversion.

## Project structure

```text
lib/
  main.dart
  app/
    app.dart
  core/
    constants/app_constants.dart
    theme/app_theme.dart
    utils/input_validators.dart
  features/
    home/home_page.dart
    convert/
      data/conversion_api_service.dart
      domain/conversion_models.dart
      presentation/convert_controller.dart
      presentation/convert_page.dart
  shared/
    widgets/primary_button.dart

test/
  smoke_test.dart
```

## Run
1. Install Flutter stable.
2. `flutter pub get`
3. `flutter run`

## Backend contract (example)
### POST `/convert-text`
```json
{
  "text": "नमस्ते दुनिया",
  "sourceLanguage": "hi"
}
```

### POST `/convert-file` (multipart)
- `file`: uploaded file
- `inputType`: `image | pdf | docx | txt`

### Response
```json
{
  "unicodeHindi": "नमस्ते दुनिया",
  "krutidev010": "..."
}
```
