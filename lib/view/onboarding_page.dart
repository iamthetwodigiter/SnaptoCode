import 'package:flutter/material.dart';
import 'package:flutter_onboarding_slider/flutter_onboarding_slider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:snaptocode/core/theme/theme.dart';
import 'package:snaptocode/core/theme/theme_provider.dart';
import 'package:snaptocode/core/utils/api_key_provider.dart';
import 'package:snaptocode/core/utils/toast.dart';
import 'package:snaptocode/view/home_page.dart';
import 'package:snaptocode/view/widgets/theme_choice.dart';
import 'package:url_launcher/url_launcher.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  late final TextEditingController _apiKeyController;
  int _selectedTheme = 0;
  final Box _userBox = Hive.box('user');
  bool _passwordVisible = false;

  @override
  void initState() {
    super.initState();
    _apiKeyController = TextEditingController();
  }

  @override
  void dispose() {
    _apiKeyController.dispose();
    super.dispose();
  }

  void _completeOnboarding() {
    if (_apiKeyController.text.trim().isEmpty) {
      Toast(
        context: context,
        title: 'Invalid Data',
        description: 'Please enter your Gemini API Key',
      );
      return;
    }

    ref.read(apiKeyProvider.notifier).setApiKey(_apiKeyController.text.trim());
    _userBox.put('onboardingComplete', true);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomePage()),
    );
  }

  Future<void> _openApiKeyLink() async {
    await launchUrl(Uri.parse('https://aistudio.google.com/apikey'));
  }

  bool _isDarkMode() {
    return ref.read(themeModeProvider.notifier).isDarkMode(context);
  }

  void _setTheme(int themeMode) {
    setState(() {
      _selectedTheme = themeMode;
    });
    ref.read(themeModeProvider.notifier).setTheme(_selectedTheme);
  }

  Widget _buildFeatureItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: AppTheme.primaryColor, size: 24),
        SizedBox(width: 15),
        Text(
          text,
          style: TextStyle(
            color: _isDarkMode()
                ? AppTheme.primaryWhite
                : AppTheme.primaryColor,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return OnBoardingSlider(
      headerBackgroundColor: _isDarkMode()
          ? AppTheme.primaryBlack
          : AppTheme.primaryWhite,
      pageBackgroundColor: _isDarkMode()
          ? AppTheme.primaryBlack
          : AppTheme.primaryWhite,
          indicatorAbove: true,
      finishButtonText: 'Get Started',
      finishButtonStyle: FinishButtonStyle(
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: AppTheme.primaryWhite,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
      ),
      skipIcon: Icon(Icons.arrow_forward_rounded, color: AppTheme.primaryWhite),
      controllerColor: AppTheme.primaryColor,
      background: [SizedBox(), SizedBox(), SizedBox()],
      totalPage: 3,
      speed: 1.8,
      pageBodies: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.auto_awesome, size: 120, color: AppTheme.primaryColor),
              SizedBox(height: 40),
              Text(
                'Welcome to SnaptoCode',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _isDarkMode()
                      ? AppTheme.primaryWhite
                      : AppTheme.primaryColor,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Transform UI screenshots into production-ready code with AI',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _isDarkMode()
                      ? AppTheme.primaryWhite
                      : AppTheme.primaryColor,
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 40),
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: _isDarkMode()
                      ? AppTheme.primaryWhite.withValues(alpha: 0.125)
                      : AppTheme.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    _buildFeatureItem(
                      Icons.phone_android,
                      'Multiple Frameworks',
                    ),
                    SizedBox(height: 12),
                    _buildFeatureItem(Icons.palette, 'Custom Styling'),
                    SizedBox(height: 12),
                    _buildFeatureItem(Icons.offline_bolt, 'Offline Access'),
                  ],
                ),
              ),
            ],
          ),
        ),

        Container(
          padding: EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.color_lens, size: 100, color: AppTheme.primaryColor),
              SizedBox(height: 40),
              Text(
                'Choose Your Theme',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _isDarkMode()
                      ? AppTheme.primaryWhite
                      : AppTheme.primaryColor,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Select the appearance that suits you best',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _isDarkMode()
                      ? AppTheme.primaryWhite
                      : AppTheme.primaryColor,
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ThemeChoice(
                    currentThemeChoice: _selectedTheme,
                    themeColor: AppTheme.primaryWhite,
                    title: 'Light',
                    titleTextColor: AppTheme.primaryBlack,
                    themeMode: 0,
                    onTap: () {
                      _setTheme(0);
                    },
                  ),
                  ThemeChoice(
                    currentThemeChoice: _selectedTheme,
                    themeColor: AppTheme.backgroundColor,
                    title: 'Dark',
                    titleTextColor: AppTheme.primaryWhite,
                    themeMode: 1,
                    onTap: () {
                      _setTheme(1);
                    },
                  ),
                  ThemeChoice(
                    currentThemeChoice: _selectedTheme,
                    themeColor:
                        MediaQuery.platformBrightnessOf(context) ==
                            Brightness.dark
                        ? AppTheme.primaryBlack
                        : AppTheme.primaryWhite,
                    title: 'System',
                    titleTextColor: AppTheme.primaryWhite,
                    themeMode: 2,
                    onTap: () {
                      _setTheme(2);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),

        Container(
          padding: EdgeInsets.symmetric(horizontal: 40),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
              final availableHeight = constraints.maxHeight - keyboardHeight;

              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: availableHeight),
                  child: IntrinsicHeight(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Spacer(flex: 1),
                        Icon(
                          Icons.vpn_key_rounded,
                          size: 100,
                          color: AppTheme.primaryColor,
                        ),
                        SizedBox(height: 40),
                        Text(
                          'Enter Your Gemini API Key',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: _isDarkMode()
                                ? AppTheme.primaryWhite
                                : AppTheme.primaryColor,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          'Get your free API key from Google AI Studio to start generating code',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: _isDarkMode()
                                ? AppTheme.primaryWhite
                                : AppTheme.primaryColor,
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                        SizedBox(height: 40),
                        TextField(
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
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide.none,
                            ),
                            prefixIcon: Icon(
                              Icons.key,
                              color: AppTheme.primaryColor,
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
                        SizedBox(height: 20),
                        ElevatedButton.icon(
                          onPressed: _openApiKeyLink,
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            backgroundColor:
                                (_isDarkMode()
                                        ? AppTheme.primaryWhite
                                        : AppTheme.primaryColor)
                                    .withValues(alpha: 0.2),
                            foregroundColor: _isDarkMode()
                                ? AppTheme.primaryWhite
                                : AppTheme.primaryColor,
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          icon: Icon(
                            Icons.open_in_new,
                            color: AppTheme.primaryColor,
                          ),
                          label: Text('Get API Key from Google AI Studio'),
                        ),
                        SizedBox(height: 20),
                        Container(
                          padding: EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color:
                                (_isDarkMode()
                                        ? AppTheme.primaryWhite
                                        : AppTheme.primaryColor)
                                    .withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.info_outline,
                                color: AppTheme.primaryColor,
                                size: 20,
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'Your API key is stored locally and never shared',
                                  style: TextStyle(
                                    color: _isDarkMode()
                                        ? AppTheme.primaryWhite
                                        : AppTheme.primaryColor,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Spacer(flex: 1),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
      onFinish: _completeOnboarding,
    );
  }
}
