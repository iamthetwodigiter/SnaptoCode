import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:insta_image_viewer/insta_image_viewer.dart';
import 'package:snaptocode/core/constants/enums.dart';
import 'package:snaptocode/core/theme/theme.dart';
import 'package:snaptocode/core/theme/theme_provider.dart';
import 'package:snaptocode/core/utils/connectivity_provider.dart';
import 'package:snaptocode/core/utils/toast.dart';
import 'package:snaptocode/core/utils/util_provider.dart';
import 'package:snaptocode/providers/providers.dart';
import 'package:snaptocode/view/result_page.dart';
import 'package:snaptocode/view/settings_page.dart';

class ConfigPage extends ConsumerStatefulWidget {
  const ConfigPage({super.key});

  @override
  ConsumerState<ConfigPage> createState() => _ConfigPageState();
}

class _ConfigPageState extends ConsumerState<ConfigPage> {
  bool _isDarkMode() {
    return ref.read(themeModeProvider.notifier).isDarkMode(context);
  }

  bool _isProModelInUse() {
    return ref.read(utilsProvider);
  }

  void _setProModelInUse(bool isProModel) {
    ref.read(utilsProvider.notifier).setProModelInUse(isProModel);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    final configState = ref.watch(configViewModelProvider);
    final configNotifier = ref.watch(configViewModelProvider.notifier);
    final scanState = ref.watch(scanViewModelProvider);
    final connectivityAsync = ref.watch(connectivityStreamProvider);

    final user = ref.watch(utilsProvider);

    final bool isOffline = connectivityAsync.when(
      data: (results) => results.contains(ConnectivityResult.none),
      loading: () => false,
      error: (_, _) => true,
    );

    ref.listen(scanViewModelProvider, (prev, next) {
      if (next.generatedCode != null && !next.isLoading) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ResultPage(
              code: next.generatedCode!,
              generatedTitle: next.generatedTitle ?? 'Generated UI',
              sourceImage: configState.selectedImage!,
              framework: configState.framework!,
              styling: configState.styling!,
              iconSet: configState.iconSet!,
            ),
          ),
        );
      }
      if (next.error != null && !next.isLoading) {
        debugPrint(next.error);
        Toast(
          context: context,
          title: 'Pro Model Usage Error',
          description:
              'You exceeded your current quota, please check your plan and billing details.',
        );
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text('Generate Code'),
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
              backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.125),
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
        child: Column(
          children: [
            if (isOffline)
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(12),
                color: AppTheme.errorColor.withValues(alpha: 0.15),
                child: Row(
                  children: [
                    Icon(Icons.wifi_off, color: AppTheme.errorColor, size: 20),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'No internet connection. Please connect to generate code.',
                        style: TextStyle(
                          color: AppTheme.errorColor,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.all(25),
                children: [
                  Stack(
                    alignment: Alignment.topRight,
                    children: [
                      InstaImageViewer(
                        child: Container(
                          height: 250,
                          width: size.width,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(15),
                            border: BoxBorder.all(
                              color: AppTheme.primaryColor,
                              width: 1.5,
                            ),
                            image: configState.selectedImage != null
                                ? DecorationImage(
                                    image: FileImage(
                                      configState.selectedImage!,
                                    ),
                                    fit: BoxFit.cover,
                                  )
                                : null,
                          ),
                          child: configState.selectedImage == null
                              ? Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    ElevatedButton(
                                      onPressed: () {
                                        configNotifier.pickImage(
                                          ImageSource.gallery,
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        fixedSize: Size(60, 60),
                                        backgroundColor: AppTheme.primaryColor
                                            .withValues(alpha: 0.125),
                                        shadowColor: AppTheme.primaryColor
                                            .withValues(alpha: 0.25),
                                        elevation: 8,
                                        shape: CircleBorder(
                                          side: BorderSide(
                                            color: AppTheme.primaryColor,
                                          ),
                                        ),
                                      ),
                                      child: Icon(
                                        Icons.photo,
                                        size: 25,
                                        color: AppTheme.primaryColor,
                                      ),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        configNotifier.pickImage(
                                          ImageSource.camera,
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        fixedSize: Size(60, 60),
                                        backgroundColor: AppTheme.primaryColor
                                            .withValues(alpha: 0.125),
                                        shadowColor: AppTheme.primaryColor
                                            .withValues(alpha: 0.25),
                                        elevation: 8,
                                        shape: CircleBorder(
                                          side: BorderSide(
                                            color: AppTheme.primaryColor,
                                          ),
                                        ),
                                      ),
                                      child: Icon(
                                        Icons.camera_alt_rounded,
                                        size: 25,
                                        color: AppTheme.primaryColor,
                                      ),
                                    ),
                                  ],
                                )
                              : null,
                        ),
                      ),
                      if (configState.selectedImage != null)
                        IconButton(
                          onPressed: () {
                            configNotifier.clearImage();
                          },
                          icon: Icon(Icons.delete),
                        ),
                    ],
                  ),
                  SizedBox(height: 10),
                  if (configState.selectedImage != null)
                    Container(
                      height: 30,
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: AppTheme.primaryColor,
                          width: 0.5,
                        ),
                      ),
                      child: Row(
                        spacing: 5,
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.tips_and_updates,
                            size: 18,
                            color: AppTheme.primaryColor.withValues(
                              alpha: 0.75,
                            ),
                          ),
                          Text(
                            'Tip: Click on the image to view fullscreen',
                            style: TextStyle(
                              color: AppTheme.primaryColor.withValues(
                                alpha: 0.75,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  SizedBox(height: 25),
                  Column(
                    spacing: 8,
                    children: [
                      DropdownMenu<Framework>(
                        initialSelection: configState.framework,
                        expandedInsets: EdgeInsets.zero,
                        label: Text(
                          'Framework',
                          style: TextStyle(
                            color: AppTheme.primaryColor,
                            fontSize: 14,
                          ),
                        ),
                        textStyle: TextStyle(
                          color: _isDarkMode()
                              ? AppTheme.primaryWhite
                              : AppTheme.primaryBlack,
                        ),
                        dropdownMenuEntries: Framework.values
                            .map(
                              (val) => DropdownMenuEntry(
                                value: val,
                                label: val.name.toUpperCase(),
                              ),
                            )
                            .toList(),
                        onSelected: (framework) {
                          configNotifier.setConfig(framework: framework);
                        },
                      ),
                      DropdownMenu<StylingLibrary>(
                        initialSelection: configState.styling,
                        expandedInsets: EdgeInsets.zero,
                        label: Text(
                          'Styling',
                          style: TextStyle(
                            color: AppTheme.primaryColor,
                            fontSize: 14,
                          ),
                        ),
                        textStyle: TextStyle(
                          color: _isDarkMode()
                              ? AppTheme.primaryWhite
                              : AppTheme.primaryBlack,
                        ),
                        dropdownMenuEntries: StylingLibrary.values
                            .map(
                              (val) => DropdownMenuEntry(
                                value: val,
                                label: val.name.toUpperCase(),
                              ),
                            )
                            .toList(),
                        onSelected: (styling) {
                          configNotifier.setConfig(styling: styling);
                        },
                      ),
                      DropdownMenu<IconSet>(
                        initialSelection: configState.iconSet,
                        expandedInsets: EdgeInsets.zero,
                        label: Text(
                          'Icon Set',
                          style: TextStyle(
                            color: AppTheme.primaryColor,
                            fontSize: 14,
                          ),
                        ),
                        textStyle: TextStyle(
                          color: _isDarkMode()
                              ? AppTheme.primaryWhite
                              : AppTheme.primaryBlack,
                        ),
                        dropdownMenuEntries: IconSet.values
                            .map(
                              (val) => DropdownMenuEntry(
                                value: val,
                                label: val.name.toUpperCase(),
                              ),
                            )
                            .toList(),
                        onSelected: (iconSet) {
                          configNotifier.setConfig(iconSet: iconSet);
                        },
                      ),
                      SwitchListTile.adaptive(
                        enableFeedback: true,
                        contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        shape: RoundedRectangleBorder(
                          side: BorderSide(color: AppTheme.primaryColor),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        title: Text(
                          'Pro Model',
                          style: TextStyle(
                            color: _isDarkMode()
                                ? AppTheme.primaryWhite
                                : AppTheme.primaryBlack,
                          ),
                        ),
                        subtitle: Text(
                          'Use Gemini 3 Pro model',
                          style: TextStyle(
                            color: _isDarkMode()
                                ? AppTheme.primaryWhite
                                : AppTheme.primaryBlack,
                          ),
                        ),
                        value: user,
                        onChanged: (isProModel) {
                          _setProModelInUse(isProModel);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (!_isProModelInUse() && scanState.isLoading)
              Container(
                height: 30,
                padding: EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppTheme.primaryColor, width: 0.5),
                ),
                child: Row(
                  spacing: 5,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.tips_and_updates,
                      size: 18,
                      color: AppTheme.primaryColor.withValues(alpha: 0.75),
                    ),
                    Text(
                      'Tip: Use Pro models for better and faster results',
                      style: TextStyle(
                        color: AppTheme.primaryColor.withValues(alpha: 0.75),
                      ),
                    ),
                  ],
                ),
              ),
            SizedBox(height: 10),
            SizedBox(
              height: 60,
              width: size.width / 1.5,
              child: FilledButton.icon(
                onPressed:
                    (configState.selectedImage == null ||
                        scanState.isLoading ||
                        isOffline)
                    ? null
                    : () async {
                        final config = configNotifier.getConfig();

                        final bytes = await configState.selectedImage!
                            .readAsBytes();

                        ref
                            .read(scanViewModelProvider.notifier)
                            .submitScan(
                              config.framework!,
                              config.styling!,
                              config.iconSet!,
                              bytes,
                            );
                      },
                style: FilledButton.styleFrom(
                  backgroundColor: _isDarkMode()
                      ? AppTheme.primaryWhite
                      : AppTheme.primaryColor.withValues(alpha: 0.8),
                  foregroundColor: _isDarkMode()
                      ? AppTheme.primaryColor
                      : AppTheme.primaryWhite,
                  disabledBackgroundColor: _isDarkMode()
                      ? AppTheme.primaryWhite.withValues(alpha: 0.35)
                      : AppTheme.primaryColor.withValues(alpha: 0.5),
                  disabledForegroundColor: AppTheme.primaryWhite.withValues(
                    alpha: 0.35,
                  ),
                  disabledIconColor: AppTheme.primaryWhite.withValues(
                    alpha: 0.35,
                  ),
                ),
                icon: scanState.isLoading
                    ? SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppTheme.primaryColor,
                        ),
                      )
                    : Icon(Icons.auto_awesome, size: 20),
                label: Text(
                  scanState.isLoading ? 'Generating...' : 'Generate Code',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
            SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
