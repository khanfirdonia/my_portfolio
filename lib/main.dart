import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'pages/galaxy_home_page.dart';
import 'theme/app_theme.dart';
import 'theme/theme_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final mode = await ThemeController.loadSavedMode();
  runApp(
    MyApp(initialThemeMode: mode, fontFamily: GoogleFonts.nunito().fontFamily),
  );
}

class MyApp extends StatefulWidget {
  final ThemeMode initialThemeMode;
  final String? fontFamily;

  const MyApp({
    super.key,
    this.initialThemeMode = ThemeMode.light,
    this.fontFamily,
  });

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final ThemeController _themeController;

  @override
  void initState() {
    super.initState();
    _themeController = ThemeController(widget.initialThemeMode);
  }

  @override
  void dispose() {
    _themeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ThemeScope(
      controller: _themeController,
      child: AnimatedBuilder(
        animation: _themeController,
        builder: (context, child) => MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'MyPortfolio Universe',
          theme: AppTheme.create(
            Brightness.light,
            fontFamily: widget.fontFamily,
          ),
          darkTheme: AppTheme.create(
            Brightness.dark,
            fontFamily: widget.fontFamily,
          ),
          themeMode: _themeController.mode,
          home: child,
        ),
        child: const GalaxyHomePage(),
      ),
    );
  }
}
