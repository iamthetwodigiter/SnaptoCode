import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:snaptocode/core/constants/enums.dart';
import 'package:snaptocode/core/theme/theme.dart';
import 'package:snaptocode/core/theme/theme_provider.dart';
import 'package:snaptocode/model/snippet_model.dart';
import 'package:snaptocode/view/home_page.dart';
import 'package:snaptocode/view/onboarding_page.dart';
// import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await Hive.initFlutter();

  Hive.registerAdapter(FrameworkAdapter());
  Hive.registerAdapter(StylingLibraryAdapter());
  Hive.registerAdapter(IconSetAdapter());
  Hive.registerAdapter(SnippetModelAdapter());
  
  await Hive.openBox<SnippetModel>('snippets');
  await Hive.openBox('user');

  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  final _userBox = Hive.box('user');

  void _setupPermissions() async {
    if (await Permission.storage.isGranted &&
        await Permission.manageExternalStorage.isGranted) {
      return;
    }
    await Permission.manageExternalStorage.request();
    await Permission.storage.request();
  }

  void _setupBox() {
    if (_userBox.get('darkMode') == null) {
      _userBox.put('darkMode', 0);
    }
    if (_userBox.get('proModel') == null) {
      _userBox.put('proModel', false);
    }
  }

  bool _isOnboardingComplete() {
    return _userBox.get('onboardingComplete') == true &&
           _userBox.get('geminiApiKey') != null;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _setupPermissions();
      _setupBox();
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = ref.watch(themeModeProvider);
    return MaterialApp(
      title: 'SnaptoCode',
      themeMode: themeProvider,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: _isOnboardingComplete() ? HomePage() : OnboardingPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
