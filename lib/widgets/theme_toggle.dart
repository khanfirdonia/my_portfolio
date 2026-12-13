import 'package:material_ui/material_ui.dart';

import '../theme/theme_controller.dart';

Future<void> _toggleTheme(BuildContext context) async {
  try {
    await ThemeScope.of(context).toggle();
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Impossible d’enregistrer le thème. Réessaie.'),
        ),
      );
    }
  }
}

class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ThemeScope.of(context);
    return IconButton(
      tooltip: controller.isDarkMode
          ? 'Activer le mode clair'
          : 'Activer le mode sombre',
      icon: Icon(
        controller.isDarkMode
            ? Icons.light_mode_rounded
            : Icons.dark_mode_rounded,
      ),
      color: Theme.of(context).colorScheme.onSurface,
      onPressed: controller.isSaving ? null : () => _toggleTheme(context),
    );
  }
}

class ThemeSwitchTile extends StatelessWidget {
  const ThemeSwitchTile({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ThemeScope.of(context);
    return SwitchListTile(
      title: const Text('Mode sombre'),
      secondary: const Icon(Icons.dark_mode_rounded),
      value: controller.isDarkMode,
      onChanged: controller.isSaving ? null : (_) => _toggleTheme(context),
    );
  }
}
