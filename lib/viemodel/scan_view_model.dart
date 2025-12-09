import 'dart:typed_data';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:snaptocode/core/constants/constants.dart';
import 'package:snaptocode/core/constants/enums.dart';
import 'package:snaptocode/services/gemini_service.dart';

class ScanState {
  final bool isLoading;
  final String? generatedCode;
  final String? generatedTitle;
  final String? error;

  ScanState({
    this.isLoading = false,
    this.generatedCode,
    this.generatedTitle,
    this.error,
  });
}

class ScanViewModel extends StateNotifier<ScanState> {
  final GeminiService _geminiService;

  ScanViewModel(this._geminiService) : super(ScanState());

  Future<void> submitScan(
    Framework framework,
    StylingLibrary styling,
    IconSet iconSet,
    Uint8List imageBytes,
  ) async {
    state = ScanState(isLoading: true);
    try {
      final results = await Future.wait([
        _geminiService.generateCodeFromSnap(
          prompt: Constants.getPrompt(framework, styling, iconSet),
          imageBytes: imageBytes,
        ),
        _geminiService.generateTitle(
          imageBytes: imageBytes,
          framework: framework.name,
        ),
      ]);

      final code = results[0];
      final title = results[1];

      if (code == null) {
        state = ScanState(error: 'Failed to generate code');
        return;
      }

      state = ScanState(
        isLoading: false,
        generatedCode: code,
        generatedTitle: title ?? 'Generated UI',
      );
    } catch (e) {
      debugPrint(e.toString());
      state = ScanState(error: e.toString());
    }
  }
}
