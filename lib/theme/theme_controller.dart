import 'package:material_ui/material_ui.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ThemeController extends ChangeNotifier {
  static const storageKey = 'myportfolio_theme_mode';
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(resetOnError: false),
  );

  ThemeController(ThemeMode initialMode) : _mode = initialMode;

  ThemeMode _mode;
  bool _isSaving = false;

  ThemeMode get mode => _mode;
  bool get isDarkMode => _mode == ThemeMode.dark;
  bool get isSaving => _isSaving;

  static Future<ThemeMode> loadSavedMode() async {
    try {
      final value = await _storage.read(key: storageKey);
      return value == 'dark' ? ThemeMode.dark : ThemeMode.light;
    } catch (_) {
      return ThemeMode.light;
    }
  }

  Future<void> toggle() async {
    if (_isSaving) return;
    final previousMode = _mode;
    _mode = isDarkMode ? ThemeMode.light : ThemeMode.dark;
    _isSaving = true;
    notifyListeners();
    try {
      await _storage.write(
        key: storageKey,
        value: isDarkMode ? 'dark' : 'light',
      );
    } catch (_) {
      _mode = previousMode;
      rethrow;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }
}

class ThemeScope extends InheritedNotifier<ThemeController> {
  const ThemeScope({
    super.key,
    required ThemeController controller,
    required super.child,
  }) : super(notifier: controller);

  static ThemeController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ThemeScope>();
    assert(scope != null, 'ThemeScope doit entourer l’application.');
    return scope!.notifier!;
  }
}
