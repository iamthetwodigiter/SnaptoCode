import 'dart:typed_data';
// import 'package:firebase_ai/firebase_ai.dart' hide GenerativeModel;
import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mime/mime.dart';

class GeminiService {
  late final GenerativeModel _model;
  bool isProModel;

  GeminiService({required this.isProModel}) {
    final userBox = Hive.box('user');
    final apiKey = userBox.get('geminiApiKey') as String?;

    if (apiKey == null || apiKey.isEmpty) {
      throw Exception('No API key found. Please complete onboarding.');
    }

    // _model = FirebaseAI.googleAI(
    //   // apiKey: apiKey,

    // ).generativeModel(
    //   model: isProModel ? 'gemini-3-pro-preview' : 'gemini-2.5-flash',
    // );
    _model = GenerativeModel(
      model: isProModel ? 'gemini-3-pro-preview' : 'gemini-2.5-flash',
      apiKey: apiKey,
    );
  }

  Future<String?> generateCodeFromSnap({
    required String prompt,
    required Uint8List imageBytes,
  }) async {
    try {
      final mimeType =
          lookupMimeType('', headerBytes: imageBytes) ?? 'image/jpeg';
      final imagePart = DataPart(mimeType, imageBytes);
      final textPart = Content.text(prompt);
      final response = await _model.generateContent([
        Content.multi([...textPart.parts, imagePart]),
      ]);

      return response.text;
    } catch (e, st) {
      debugPrintStack(stackTrace: st);
      throw Exception('Firebase AI Error: $e');
    }
  }

  Future<String?> generateTitle({
    required Uint8List imageBytes,
    required String framework,
  }) async {
    try {
      final mimeType =
          lookupMimeType('', headerBytes: imageBytes) ?? 'image/jpeg';
      final imagePart = DataPart(mimeType, imageBytes);
      final prompt =
          '''
Analyze this UI screenshot and generate a short, descriptive title (max 5 words) that describes what this screen/component is.
Focus on the main purpose or feature visible in the image.
Format: Just return the title, nothing else. Examples: "Login Screen", "User Profile Card", "Shopping Cart Page", "Navigation Menu Bar"
Framework context: $framework
''';
      final textPart = Content.text(prompt);
      final response = await _model.generateContent([
        Content.multi([...textPart.parts, imagePart]),
      ]);

      return response.text?.trim().replaceAll('"', '');
    } catch (e) {
      debugPrint('Title generation error: $e');
      return null;
    }
  }
}
