import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:snaptocode/model/snippet_model.dart';
import 'package:snaptocode/core/utils/util_provider.dart';
import 'package:snaptocode/services/gemini_service.dart';
import 'package:snaptocode/viemodel/config_view_model.dart';
import 'package:snaptocode/viemodel/scan_view_model.dart';

final geminiServiceProvider = Provider((ref) {
  final isProModel = ref.watch(utilsProvider);
  return GeminiService(isProModel: isProModel);
});

final scanViewModelProvider = StateNotifierProvider<ScanViewModel, ScanState>((
  ref,
) {
  final geminiService = ref.watch(geminiServiceProvider);
  return ScanViewModel(geminiService);
});

final historyProvider = Provider<List<SnippetModel>>((ref) {
  final box = Hive.box<SnippetModel>('snippets');
  return box.values.toList()
    ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
});

final configViewModelProvider =
    StateNotifierProvider.autoDispose<ConfigViewModel, ConfigState>(
      (ref) => ConfigViewModel(),
    );