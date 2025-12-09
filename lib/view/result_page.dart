import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_highlight/flutter_highlight.dart';
import 'package:flutter_highlight/themes/vs2015.dart';
import 'package:flutter_highlight/themes/atom-one-light.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:snaptocode/core/constants/enums.dart';
import 'package:snaptocode/core/theme/theme.dart';
import 'package:snaptocode/core/theme/theme_provider.dart';
import 'package:snaptocode/core/utils/toast.dart';
import 'package:snaptocode/model/snippet_model.dart';
import 'package:toastification/toastification.dart';
import 'package:uuid/uuid.dart';

class ResultPage extends ConsumerStatefulWidget {
  final String code;
  final String generatedTitle;
  final File sourceImage;
  final Framework framework;
  final StylingLibrary styling;
  final IconSet iconSet;
  final bool isOffline;
  final String? markdownPath;

  const ResultPage({
    super.key,
    required this.code,
    required this.generatedTitle,
    required this.sourceImage,
    required this.framework,
    required this.styling,
    required this.iconSet,
    this.isOffline = false,
    this.markdownPath,
  });

  @override
  ConsumerState<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends ConsumerState<ResultPage> {
  bool _isAutoSaved = false;
  String? displayCode;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCode();
      if (!widget.isOffline) {
        _autoSaveSnippet();
      }
    });
  }

  Future<void> _loadCode() async {
    if (widget.isOffline && widget.markdownPath != null) {
      try {
        final file = File(widget.markdownPath!);
        final content = await file.readAsString();

        final codeMatch = RegExp(
          r'```[\w]*\n([\s\S]*?)\n```',
        ).firstMatch(content);
        if (codeMatch != null) {
          setState(() {
            displayCode = codeMatch.group(1)?.trim() ?? widget.code;
          });
          return;
        }
      } catch (e) {
        debugPrint('Error loading markdown: $e');
      }
    }
    setState(() {
      displayCode = _cleanCode(widget.code);
    });
  }

  Future<void> _autoSaveSnippet() async {
    if (_isAutoSaved) return;

    try {
      final baseDir = Directory('/storage/emulated/0/SnaptoCode');
      
      final sanitizedTitle = widget.generatedTitle
          .replaceAll(RegExp(r'[<>:"/\\|?*]'), '_')
          .trim();
      
      final projectDir = Directory('${baseDir.path}/$sanitizedTitle');
      
      if (!await projectDir.exists()) {
        await projectDir.create(recursive: true);
      }

      final uuid = const Uuid().v4();

      final imagePath = '${projectDir.path}/screenshot.jpg';
      await widget.sourceImage.copy(imagePath);

      final fileExtension = _getFileExtension(widget.framework);
      final codePath = '${projectDir.path}/code.md';

      final markdownContent = '''# ${widget.generatedTitle}

**Framework:** ${widget.framework.name}  
**Styling:** ${widget.styling.name}  
**Icons:** ${widget.iconSet.name}  
**Created:** ${DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now())}

---

## Code

```$fileExtension
${_cleanCode(widget.code)}
```

---

## Project Structure
- Screenshot: `screenshot.jpg`
- Code: `code.md`
- Framework: ${widget.framework.name}
''';

      final codeFile = File(codePath);
      await codeFile.writeAsString(markdownContent);

      final newSnippet = SnippetModel(
        id: uuid,
        title: widget.generatedTitle,
        code: widget.code,
        framework: widget.framework,
        styling: widget.styling,
        iconSet: widget.iconSet,
        createdAt: DateTime.now(),
        localImagePath: imagePath,
        generatedTitle: widget.generatedTitle,
        markdownPath: codePath,
      );

      final box = Hive.box<SnippetModel>('snippets');
      await box.add(newSnippet);

      setState(() => _isAutoSaved = true);
      
      debugPrint('Auto-saved to: ${projectDir.path}');
      
      if (mounted) {
        Toast(
          context: context,
          title: 'Auto-saved',
          description: 'Saved to: $sanitizedTitle/',
          type: ToastificationType.success,
        );
      }
    } catch (e) {
      debugPrint('Auto-save failed: $e');
    }
  }

  String _getLanguageForFramework(Framework framework) {
    switch (framework) {
      case Framework.flutter:
        return 'dart';
      case Framework.react:
      case Framework.reactNative:
        return 'jsx';
      case Framework.angular:
        return 'typescript';
      case Framework.vue:
        return 'vue';
      case Framework.htmlCss:
        return 'html';
    }
  }

  String _getFileExtension(Framework framework) {
    switch (framework) {
      case Framework.flutter:
        return 'dart';
      case Framework.react:
      case Framework.reactNative:
        return 'jsx';
      case Framework.angular:
        return 'ts';
      case Framework.vue:
        return 'vue';
      case Framework.htmlCss:
        return 'html';
    }
  }

  String _cleanCode(String code) {
    final cleaned = code
        .replaceAll(RegExp(r'```[\w]*\n'), '')
        .replaceAll('```', '')
        .trim();
    
    return cleaned;
  }

  bool _isDarkMode() {
    return ref.read(themeModeProvider.notifier).isDarkMode(context);
  }

  @override
  Widget build(BuildContext context) {
    final language = _getLanguageForFramework(widget.framework);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.generatedTitle, style: TextStyle(fontSize: 18)),
            Text(
              '${widget.framework.name} • $language',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            ),
          ],
        ),
        actions: [
          if (_isAutoSaved)
            Padding(
              padding: EdgeInsets.only(right: 8),
              child: Chip(
                label: Text(
                  'Saved',
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                ),
                backgroundColor: AppTheme.successColor.withValues(alpha: 0.2),
                side: BorderSide(color: AppTheme.successColor),
                avatar: Icon(
                  Icons.check_circle,
                  size: 16,
                  color: AppTheme.successColor,
                ),
              ),
            ),
          if (widget.isOffline)
            Padding(
              padding: EdgeInsets.only(right: 8),
              child: Chip(
                label: Text(
                  'Offline',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
                backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.2),
                side: BorderSide(color: AppTheme.primaryColor),
              ),
            ),
          IconButton(
            onPressed: _copyToClipboard,
            icon: Icon(Icons.copy),
            tooltip: 'Copy Code',
          ),
        ],
      ),
      body: displayCode == null || displayCode!.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Loading code...'),
                ],
              ),
            )
          : Container(
              color: _isDarkMode() 
                  ? Color(0xFF1E1E1E) 
                  : Color(0xFFFAFAFA),
              child: SingleChildScrollView(
                child: HighlightView(
                  displayCode!,
                  language: language,
                  theme: _isDarkMode() ? vs2015Theme : atomOneLightTheme,
                  padding: EdgeInsets.all(16),
                  textStyle: TextStyle(
                    fontFamily: 'Courier',
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ),
            ),
    );
  }

  void _copyToClipboard() {
    Clipboard.setData(ClipboardData(text: displayCode!));
    Toast(
      context: context,
      title: 'Success',
      description: 'Code copied to clipboard!',
      type: ToastificationType.success,
    );
  }
}
