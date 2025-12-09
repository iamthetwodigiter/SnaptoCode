import 'package:flutter_riverpod/legacy.dart';
import 'package:snaptocode/core/utils/util_services.dart';

class ApiKeyNotifier extends StateNotifier<String> {
  ApiKeyNotifier() : super('');

  String getApiKey() {
    return UtilServices.getGeminiApiKey();
  }

  void setApiKey(String key) {
    UtilServices.setGeminiApiKey(key);
  }
}

final apiKeyProvider = StateNotifierProvider<ApiKeyNotifier, String>(
  (ref) => ApiKeyNotifier(),
);
