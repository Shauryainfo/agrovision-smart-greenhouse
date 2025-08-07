import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/theme_provider.dart';

class ThemeToggleWidget extends ConsumerWidget {
  final bool showLabel;
  final double size;
  final Color? backgroundColor;
  final Color? iconColor;

  const ThemeToggleWidget({
    super.key,
    this.showLabel = false,
    this.size = 40,
    this.backgroundColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeState = ref.watch(themeProvider);
    final settings = themeState.settings;
    final themeNotifier = ref.read(themeProvider.notifier);

    return PopupMenuButton<AppThemeMode>(
      icon: _buildThemeIcon(settings.themeMode),
      onSelected: (mode) => themeNotifier.updateThemeMode(mode),
      itemBuilder: (context) => [
        _buildThemeMenuItem(
          context,
          AppThemeMode.light,
          'Light',
          Icons.light_mode,
          settings.themeMode == AppThemeMode.light,
        ),
        _buildThemeMenuItem(
          context,
          AppThemeMode.dark,
          'Dark',
          Icons.dark_mode,
          settings.themeMode == AppThemeMode.dark,
        ),
        _buildThemeMenuItem(
          context,
          AppThemeMode.system,
          'System',
          Icons.brightness_auto,
          settings.themeMode == AppThemeMode.system,
        ),
      ],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radius12),
      ),
      elevation: 8,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: backgroundColor != null 
              ? null 
              : AppTheme.cardGradient,
          color: backgroundColor,
          borderRadius: BorderRadius.circular(AppTheme.radius12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          _getThemeIcon(settings.themeMode),
          color: iconColor ?? AppTheme.primaryColor,
          size: size * 0.5,
        ),
      ),
    );
  }

  Widget _buildThemeIcon(AppThemeMode mode) {
    return Icon(
      _getThemeIcon(mode),
      color: iconColor ?? AppTheme.primaryColor,
      size: size * 0.5,
    );
  }

  IconData _getThemeIcon(AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.light:
        return Icons.light_mode;
      case AppThemeMode.dark:
        return Icons.dark_mode;
      case AppThemeMode.system:
        return Icons.brightness_auto;
    }
  }

  PopupMenuItem<AppThemeMode> _buildThemeMenuItem(
    BuildContext context,
    AppThemeMode mode,
    String label,
    IconData icon,
    bool isSelected,
  ) {
    return PopupMenuItem<AppThemeMode>(
      value: mode,
      child: Row(
        children: [
          Icon(
            icon,
            color: isSelected ? AppTheme.primaryColor : AppTheme.textSecondary,
            size: 20,
          ),
          const SizedBox(width: AppTheme.spacing12),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: isSelected ? AppTheme.primaryColor : AppTheme.textPrimary,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              fontFamily: AppTheme.fontFamily,
            ),
          ),
          const Spacer(),
          if (isSelected)
            Icon(
              Icons.check,
              color: AppTheme.primaryColor,
              size: 16,
            ),
        ],
      ),
    );
  }
}

// Simple theme toggle button for app bar
class ThemeToggleButton extends ConsumerWidget {
  final double size;
  final Color? backgroundColor;
  final Color? iconColor;

  const ThemeToggleButton({
    super.key,
    this.size = 40,
    this.backgroundColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeState = ref.watch(themeProvider);
    final settings = themeState.settings;
    final themeNotifier = ref.read(themeProvider.notifier);

    return GestureDetector(
      onTap: () => _showThemeOptions(context, ref, settings, themeNotifier),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: backgroundColor != null 
              ? null 
              : AppTheme.cardGradient,
          color: backgroundColor,
          borderRadius: BorderRadius.circular(AppTheme.radius12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          _getThemeIcon(settings.themeMode),
          color: iconColor ?? AppTheme.primaryColor,
          size: size * 0.5,
        ),
      ),
    );
  }

  IconData _getThemeIcon(AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.light:
        return Icons.light_mode;
      case AppThemeMode.dark:
        return Icons.dark_mode;
      case AppThemeMode.system:
        return Icons.brightness_auto;
    }
  }

  void _showThemeOptions(
    BuildContext context,
    WidgetRef ref,
    ThemeSettings settings,
    ThemeNotifier themeNotifier,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          gradient: AppTheme.cardGradient,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(AppTheme.radius20),
            topRight: Radius.circular(AppTheme.radius20),
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: AppTheme.spacing12),
                decoration: BoxDecoration(
                  color: AppTheme.textTertiary,
                  borderRadius: BorderRadius.circular(AppTheme.radius2),
                ),
              ),
              
              // Title
              Padding(
                padding: const EdgeInsets.all(AppTheme.spacing20),
                child: Text(
                  'Choose Theme',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ),
              
              // Theme Options
              ...AppThemeMode.values.map((mode) => _buildThemeOption(
                context,
                mode,
                settings.themeMode == mode,
                themeNotifier,
              )),
              
              const SizedBox(height: AppTheme.spacing20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThemeOption(
    BuildContext context,
    AppThemeMode mode,
    bool isSelected,
    ThemeNotifier themeNotifier,
  ) {
    final displayName = themeNotifier.getThemeModeDisplayName(mode);
    final description = themeNotifier.getThemeModeDescription(mode);
    final icon = themeNotifier.getThemeModeIcon(mode);

    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(AppTheme.spacing8),
        decoration: BoxDecoration(
          color: isSelected 
              ? AppTheme.primaryColor.withOpacity(0.2)
              : AppTheme.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(AppTheme.radius8),
        ),
        child: Icon(
          icon,
          color: isSelected ? AppTheme.primaryColor : AppTheme.textSecondary,
          size: 20,
        ),
      ),
      title: Text(
        displayName,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          color: isSelected ? AppTheme.primaryColor : AppTheme.textPrimary,
          fontFamily: AppTheme.fontFamily,
        ),
      ),
      subtitle: Text(
        description,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: AppTheme.textSecondary,
          fontFamily: AppTheme.fontFamily,
        ),
      ),
      trailing: isSelected
          ? Icon(
              Icons.check_circle,
              color: AppTheme.primaryColor,
              size: 20,
            )
          : null,
      onTap: () {
        themeNotifier.updateThemeMode(mode);
        Navigator.of(context).pop();
      },
    );
  }
} 