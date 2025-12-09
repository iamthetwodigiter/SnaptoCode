import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:snaptocode/core/theme/theme.dart';
import 'package:snaptocode/core/theme/theme_provider.dart';
import 'package:snaptocode/core/utils/api_key_provider.dart';
import 'package:snaptocode/core/utils/toast.dart';
import 'package:snaptocode/core/utils/util_provider.dart';
import 'package:snaptocode/core/utils/util_services.dart';
import 'package:snaptocode/view/widgets/theme_choice.dart';

class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  late final TextEditingController _apiKeyController;
  int _currentThemeChoice = UtilServices.getCurrentThemeChoice();

  bool _passwordVisible = false;

  @override
  void initState() {
    super.initState();
    _apiKeyController = TextEditingController(
      text: UtilServices.getGeminiApiKey(),
    );
  }

  @override
  void dispose() {
    _apiKeyController.dispose();
    super.dispose();
  }

  void _setThemeMode(int mode) {
    ref.read(themeModeProvider.notifier).setTheme(mode);
  }

  void _setProModelInUse(bool isProModel) {
    ref.read(utilsProvider.notifier).setProModelInUse(isProModel);
  }

  bool _isDarkMode() {
    return ref.read(themeModeProvider.notifier).isDarkMode(context);
  }

  void _updateApiKey(String key) {
    ref.read(apiKeyProvider.notifier).setApiKey(key);
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(utilsProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 15),
          children: [
            SwitchListTile.adaptive(
              isThreeLine: true,
              enableFeedback: true,
              contentPadding: EdgeInsets.symmetric(horizontal: 10),
              tileColor: AppTheme.primaryColor.withValues(alpha: 0.15),
              shape: RoundedRectangleBorder(
                side: BorderSide(color: AppTheme.primaryColor),
                borderRadius: BorderRadius.circular(15),
              ),
              title: Text(
                'Use Pro Model',
                style: TextStyle(
                  color: _isDarkMode()
                      ? AppTheme.primaryWhite
                      : AppTheme.primaryBlack,
                ),
              ),
              subtitle: Text(
                'Use Gemini 3 Pro instead of Gemini 2.5 Flash\n[Keep in check your usage to avoid unnecessary billing]',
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

            SizedBox(height: 10),
            ExpansionTile(
              enableFeedback: true,
              initiallyExpanded: true,
              backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.15),
              collapsedBackgroundColor: AppTheme.primaryColor.withValues(
                alpha: 0.15,
              ),
              iconColor: AppTheme.primaryColor,
              collapsedIconColor: AppTheme.primaryColor,
              shape: RoundedRectangleBorder(
                side: BorderSide(color: AppTheme.primaryColor),
                borderRadius: BorderRadius.circular(15),
              ),
              collapsedShape: RoundedRectangleBorder(
                side: BorderSide(color: AppTheme.primaryColor),
                borderRadius: BorderRadius.circular(15),
              ),
              title: Text(
                'Update Gemini API Key',
                style: TextStyle(
                  color: _isDarkMode()
                      ? AppTheme.primaryWhite
                      : AppTheme.primaryBlack,
                ),
              ),
              // trailing: FilledButton(
              //   onPressed: () {},
              //   style: FilledButton.styleFrom(
              //     backgroundColor: AppTheme.primaryColor,
              //   ),
              //   child: Text('Update'),
              // ),
              children: [
                Padding(
                  padding: EdgeInsets.all(5),
                  child: TextField(
                    controller: _apiKeyController,
                    onChanged: (key) {
                      setState(() {
                        _apiKeyController.text = key;
                      });
                    },
                    style: TextStyle(
                      color: _isDarkMode()
                          ? AppTheme.primaryWhite
                          : AppTheme.primaryBlack,
                    ),
                    obscureText: !_passwordVisible,
                    decoration: InputDecoration(
                      hintText: 'Paste your API key here',
                      hintStyle: TextStyle(
                        color:
                            (_isDarkMode()
                                    ? AppTheme.primaryWhite
                                    : AppTheme.primaryBlack)
                                .withValues(alpha: 0.5),
                      ),
                      filled: true,
                      fillColor:
                          (_isDarkMode()
                                  ? AppTheme.primaryWhite
                                  : AppTheme.primaryColor)
                              .withValues(alpha: 0.2),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _passwordVisible = !_passwordVisible;
                          });
                        },
                        icon: Icon(
                          _passwordVisible
                              ? Icons.visibility_rounded
                              : Icons.visibility_off_rounded,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (_apiKeyController.text.isEmpty) {
                      Toast(
                        context: context,
                        title: 'Invalid API Key',
                        description: 'Please provide a valid API Key to update',
                      );
                      return;
                    }
                    _updateApiKey(_apiKeyController.text.trim());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isDarkMode()
                        ? AppTheme.primaryColor.withValues(alpha: 0.2)
                        : AppTheme.primaryWhite,
                    foregroundColor: _isDarkMode()
                        ? AppTheme.primaryWhite
                        : AppTheme.primaryColor,
                    shadowColor: AppTheme.primaryColor.withValues(alpha: 0.4),
                    elevation: 10,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    side: BorderSide(color: AppTheme.primaryColor),
                  ),
                  child: Text(
                    'Update',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 10),
              ],
            ),

            SizedBox(height: 10),

            ExpansionTile(
              initiallyExpanded: true,
              backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.15),
              collapsedBackgroundColor: AppTheme.primaryColor.withValues(
                alpha: 0.15,
              ),
              iconColor: AppTheme.primaryColor,
              collapsedIconColor: AppTheme.primaryColor,
              shape: RoundedRectangleBorder(
                side: BorderSide(color: AppTheme.primaryColor),
                borderRadius: BorderRadius.circular(15),
              ),
              collapsedShape: RoundedRectangleBorder(
                side: BorderSide(color: AppTheme.primaryColor),
                borderRadius: BorderRadius.circular(15),
              ),
              title: Text(
                'Dark Mode',
                style: TextStyle(
                  color: _isDarkMode()
                      ? AppTheme.primaryWhite
                      : AppTheme.primaryBlack,
                ),
              ),
              subtitle: Text(
                'Select a theme for the app',
                style: TextStyle(
                  color: _isDarkMode()
                      ? AppTheme.primaryWhite
                      : AppTheme.primaryBlack,
                ),
              ),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ThemeChoice(
                      currentThemeChoice: _currentThemeChoice,
                      title: 'Light Mode',
                      titleTextColor: AppTheme.primaryBlack,
                      themeColor: AppTheme.primaryWhite,
                      themeMode: 0,
                      onTap: () {
                        setState(() {
                          _currentThemeChoice = 0;
                          _setThemeMode(0);
                        });
                      },
                    ),
                    ThemeChoice(
                      currentThemeChoice: _currentThemeChoice,
                      title: 'Dark Mode',
                      titleTextColor: AppTheme.primaryWhite,
                      themeColor: AppTheme.primaryBlack,
                      themeMode: 1,
                      onTap: () {
                        setState(() {
                          _currentThemeChoice = 1;
                          _setThemeMode(1);
                        });
                      },
                    ),
                    ThemeChoice(
                      currentThemeChoice: _currentThemeChoice,
                      title: 'System Choice',
                      themeColor:
                          Theme.brightnessOf(context) == Brightness.light
                          ? AppTheme.primaryWhite
                          : AppTheme.primaryBlack,
                      titleTextColor:
                          Theme.brightnessOf(context) == Brightness.dark
                          ? AppTheme.primaryWhite
                          : AppTheme.primaryBlack,
                      themeMode: 2,
                      onTap: () {
                        setState(() {
                          _currentThemeChoice = 2;
                          _setThemeMode(2);
                        });
                      },
                    ),
                  ],
                ),
                SizedBox(height: 10),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
