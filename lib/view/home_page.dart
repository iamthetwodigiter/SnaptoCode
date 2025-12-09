import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:snaptocode/core/theme/theme.dart';
import 'package:snaptocode/core/theme/theme_provider.dart';
import 'package:snaptocode/model/snippet_model.dart';
import 'package:snaptocode/view/config_page.dart';
import 'package:snaptocode/view/result_page.dart';
import 'package:snaptocode/view/settings_page.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final Box _historyBox = Hive.box<SnippetModel>('snippets');

  bool _isDarkMode() {
    return ref.read(themeModeProvider.notifier).isDarkMode(context);
  }

  Widget _buildTag(String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppTheme.primaryColor.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: AppTheme.primaryColor,
          fontSize: 9,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  IconData _getFrameworkIcon(String framework) {
    switch (framework.toLowerCase()) {
      case 'flutter':
        return Icons.flutter_dash;
      case 'react':
      case 'reactnative':
        return Icons.web;
      case 'angular':
        return Icons.code;
      case 'vue':
        return Icons.web_asset;
      case 'htmlcss':
        return Icons.html;
      default:
        return Icons.code;
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return ValueListenableBuilder(
      valueListenable: _historyBox.listenable(),
      builder: (context, box, child) {
        final snippets = (box.values).toList()
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
        return Scaffold(
          appBar: AppBar(
            title: Text('SnaptoCode'),
            actions: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SettingsPage()),
                  );
                },
                style: IconButton.styleFrom(
                  padding: EdgeInsets.zero,
                  backgroundColor: AppTheme.primaryColor.withValues(
                    alpha: 0.125,
                  ),
                  shadowColor: AppTheme.primaryColor.withValues(alpha: 0.25),
                  elevation: 5,
                  shape: CircleBorder(
                    side: BorderSide(color: AppTheme.primaryColor),
                  ),
                ),
                icon: Icon(Icons.settings, color: AppTheme.primaryColor),
              ),
            ],
            actionsPadding: EdgeInsets.only(right: 10),
          ),
          body: SafeArea(
            child: SizedBox(
              width: size.width,
              child: snippets.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.auto_awesome_outlined,
                            size: 100,
                            color: AppTheme.primaryColor,
                          ),
                          SizedBox(height: 20),
                          Text(
                            'No code generated yet!',
                            style: TextStyle(
                              color: _isDarkMode()
                                  ? AppTheme.primaryWhite
                                  : AppTheme.primaryBlack,
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Tap + to create your first snippet',
                            style: TextStyle(
                              color: _isDarkMode()
                                  ? AppTheme.primaryWhite.withValues(alpha: 0.6)
                                  : AppTheme.primaryBlack.withValues(
                                      alpha: 0.6,
                                    ),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    )
                  : SingleChildScrollView(
                      padding: EdgeInsets.all(10),
                      child: Wrap(
                        direction: Axis.horizontal,
                        alignment: WrapAlignment.center,
                        runAlignment: WrapAlignment.center,
                        spacing: 10,
                        runSpacing: 10,
                        children: List.generate(snippets.length, (index) {
                          final SnippetModel snippet = snippets.elementAt(
                            index,
                          );
                          return InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ResultPage(
                                    code: snippet.code,
                                    generatedTitle:
                                        snippet.generatedTitle ??
                                        snippet.title.split(' - ').first,
                                    sourceImage: File(snippet.localImagePath),
                                    framework: snippet.framework,
                                    styling: snippet.styling,
                                    iconSet: snippet.iconSet,
                                    isOffline: true,
                                    markdownPath: snippet.markdownPath,
                                  ),
                                ),
                              );
                            },
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              height: 275,
                              width: size.width / 2.2,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    AppTheme.primaryColor.withValues(
                                      alpha: 0.15,
                                    ),
                                    AppTheme.primaryColor.withValues(
                                      alpha: 0.05,
                                    ),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: AppTheme.primaryColor.withValues(
                                    alpha: 0.2,
                                  ),
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppTheme.primaryColor.withValues(
                                      alpha: 0.1,
                                    ),
                                    blurRadius: 10,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Stack(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(20),
                                          topRight: Radius.circular(20),
                                        ),
                                        child: Image.file(
                                          File(snippet.localImagePath),
                                          height: 150,
                                          width: double.infinity,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      Positioned(
                                        top: 10,
                                        right: 10,
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppTheme.primaryWhite,
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                            border: Border.all(
                                              color: AppTheme.primaryColor,
                                              width: 0.5,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: AppTheme.primaryColor
                                                    .withValues(alpha: 0.2),
                                                blurRadius: 4,
                                                offset: Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                _getFrameworkIcon(
                                                  snippet.framework.name,
                                                ),
                                                size: 14,
                                                color: AppTheme.primaryColor,
                                              ),
                                              SizedBox(width: 4),
                                              Text(
                                                snippet.framework.name,
                                                style: TextStyle(
                                                  color: AppTheme.primaryColor,
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.all(12),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            snippet.generatedTitle ??
                                                'Generated UI',
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color: _isDarkMode()
                                                  ? AppTheme.primaryWhite
                                                  : AppTheme.primaryBlack,
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                              height: 1.2,
                                            ),
                                          ),

                                          SizedBox(height: 8),

                                          Wrap(
                                            spacing: 4,
                                            runSpacing: 4,
                                            children: [
                                              _buildTag(snippet.styling.name),
                                              _buildTag(snippet.iconSet.name),
                                            ],
                                          ),

                                          Spacer(),

                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Icon(
                                                    Icons.access_time,
                                                    size: 12,
                                                    color: _isDarkMode()
                                                        ? AppTheme.primaryWhite
                                                              .withValues(
                                                                alpha: 0.5,
                                                              )
                                                        : AppTheme.primaryBlack
                                                              .withValues(
                                                                alpha: 0.5,
                                                              ),
                                                  ),
                                                  SizedBox(width: 4),
                                                  Text(
                                                    DateFormat(
                                                      'd/MM/yy',
                                                    ).format(snippet.createdAt),
                                                    style: TextStyle(
                                                      color: _isDarkMode()
                                                          ? AppTheme
                                                                .primaryWhite
                                                                .withValues(
                                                                  alpha: 0.5,
                                                                )
                                                          : AppTheme
                                                                .primaryBlack
                                                                .withValues(
                                                                  alpha: 0.5,
                                                                ),
                                                      fontSize: 11,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Container(
                                                padding: EdgeInsets.all(6),
                                                decoration: BoxDecoration(
                                                  color: AppTheme.primaryColor
                                                      .withValues(alpha: 0.1),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Icon(
                                                  Icons.arrow_forward,
                                                  size: 14,
                                                  color: AppTheme.primaryColor,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ConfigPage()),
              );
            },
            shape: CircleBorder(),
            child: Icon(Icons.add, color: AppTheme.primaryColor, size: 30),
          ),
        );
      },
    );
  }
}
