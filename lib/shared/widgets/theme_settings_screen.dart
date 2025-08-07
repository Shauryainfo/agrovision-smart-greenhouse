import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/theme_provider.dart';
import 'dart:math' as math;

class ThemeSettingsScreen extends ConsumerStatefulWidget {
  const ThemeSettingsScreen({super.key});

  @override
  ConsumerState<ThemeSettingsScreen> createState() => _ThemeSettingsScreenState();
}

class _ThemeSettingsScreenState extends ConsumerState<ThemeSettingsScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));
    
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeState = ref.watch(themeProvider);
    final settings = themeState.settings;
    final isLoading = ref.watch(themeLoadingProvider);
    final error = ref.watch(themeErrorProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.subtleGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Modern Header
              _buildHeader(),
              
              // Content
              Expanded(
                child: isLoading
                    ? const Center(
                        child: CircularProgressIndicator(color: AppTheme.primaryColor),
                      )
                    : FadeTransition(
                        opacity: _fadeAnimation,
                        child: SlideTransition(
                          position: _slideAnimation,
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.all(AppTheme.spacing20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Theme Mode Selection
                                _buildThemeModeSection(),
                                
                                const SizedBox(height: AppTheme.spacing24),
                                
                                // Color Customization
                                _buildColorSection(),
                                
                                const SizedBox(height: AppTheme.spacing24),
                                
                                // Typography Settings
                                _buildTypographySection(),
                                
                                const SizedBox(height: AppTheme.spacing24),
                                
                                // Accessibility Settings
                                _buildAccessibilitySection(),
                                
                                const SizedBox(height: AppTheme.spacing24),
                                
                                // Effects Settings
                                _buildEffectsSection(),
                                
                                const SizedBox(height: AppTheme.spacing32),
                                
                                // Action Buttons
                                _buildActionButtons(),
                                
                                // Error Display
                                if (error != null) _buildErrorCard(error),
                              ],
                            ),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.spacing20,
        vertical: AppTheme.spacing16,
      ),
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(AppTheme.radius24),
          bottomRight: Radius.circular(AppTheme.radius24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: AppTheme.cardGradient,
              borderRadius: BorderRadius.circular(AppTheme.radius16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
              tooltip: 'Back',
            ),
          ),
          const SizedBox(width: AppTheme.spacing16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Theme Settings',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontFamily,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: AppTheme.spacing4),
                Text(
                  'Customize your app appearance',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withOpacity(0.9),
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ],
            ),
          ),
          _buildThemePreview(),
        ],
      ),
    );
  }

  Widget _buildThemePreview() {
    final settings = ref.watch(themeSettingsProvider);
    final isDark = settings.themeMode == AppThemeMode.dark;
    
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        gradient: isDark ? AppTheme.darkGradient : AppTheme.lightGradient,
        borderRadius: BorderRadius.circular(AppTheme.radius16),
        border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Icon(
        isDark ? Icons.dark_mode : Icons.light_mode,
        color: Colors.white,
        size: 24,
      ),
    );
  }

  Widget _buildThemeModeSection() {
    final settings = ref.watch(themeSettingsProvider);
    final themeNotifier = ref.read(themeProvider.notifier);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radius16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.brightness_6, color: AppTheme.primaryColor, size: 24),
                const SizedBox(width: AppTheme.spacing8),
                Text(
                  'Theme Mode',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing16),
            
            // Theme Mode Options
            ...AppThemeMode.values.map((mode) => _buildThemeModeOption(
              mode: mode,
              isSelected: settings.themeMode == mode,
              onTap: () => themeNotifier.updateThemeMode(mode),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeModeOption({
    required AppThemeMode mode,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final themeNotifier = ref.read(themeProvider.notifier);
    final displayName = themeNotifier.getThemeModeDisplayName(mode);
    final description = themeNotifier.getThemeModeDescription(mode);
    final icon = themeNotifier.getThemeModeIcon(mode);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppTheme.spacing12),
        padding: const EdgeInsets.all(AppTheme.spacing16),
        decoration: BoxDecoration(
          gradient: isSelected ? AppTheme.primaryGradient : AppTheme.cardGradient,
          borderRadius: BorderRadius.circular(AppTheme.radius12),
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : AppTheme.textTertiary.withOpacity(0.2),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected ? [
            BoxShadow(
              color: AppTheme.primaryColor.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ] : null,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppTheme.spacing8),
              decoration: BoxDecoration(
                color: isSelected ? Colors.white.withOpacity(0.2) : AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppTheme.radius8),
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : AppTheme.primaryColor,
                size: 20,
              ),
            ),
            const SizedBox(width: AppTheme.spacing12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    displayName,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : AppTheme.textPrimary,
                      fontFamily: AppTheme.fontFamily,
                    ),
                  ),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isSelected ? Colors.white.withOpacity(0.9) : AppTheme.textSecondary,
                      fontFamily: AppTheme.fontFamily,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Container(
                padding: const EdgeInsets.all(AppTheme.spacing4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check,
                  color: AppTheme.primaryColor,
                  size: 16,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildColorSection() {
    final settings = ref.watch(themeSettingsProvider);
    final themeNotifier = ref.read(themeProvider.notifier);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radius16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.palette, color: AppTheme.primaryColor, size: 24),
                const SizedBox(width: AppTheme.spacing8),
                Text(
                  'Colors',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing16),
            
            // Primary Color
            _buildColorPicker(
              title: 'Primary Color',
              subtitle: 'Main app color',
              color: Color(int.parse(settings.primaryColor.replaceAll('#', '0xFF'))),
              onChanged: (color) {
                themeNotifier.updatePrimaryColor('#${color.value.toRadixString(16).substring(2)}');
              },
            ),
            
            const SizedBox(height: AppTheme.spacing16),
            
            // Accent Color
            _buildColorPicker(
              title: 'Accent Color',
              subtitle: 'Secondary app color',
              color: Color(int.parse(settings.accentColor.replaceAll('#', '0xFF'))),
              onChanged: (color) {
                themeNotifier.updateAccentColor('#${color.value.toRadixString(16).substring(2)}');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildColorPicker({
    required String title,
    required String subtitle,
    required Color color,
    required ValueChanged<Color> onChanged,
  }) {
    final predefinedColors = [
      const Color(0xFF6366F1), // Indigo
      const Color(0xFF06B6D4), // Cyan
      const Color(0xFF10B981), // Emerald
      const Color(0xFFF59E0B), // Amber
      const Color(0xFFEF4444), // Red
      const Color(0xFF8B5CF6), // Violet
      const Color(0xFFEC4899), // Pink
      const Color(0xFF84CC16), // Lime
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
            fontFamily: AppTheme.fontFamily,
          ),
        ),
        const SizedBox(height: AppTheme.spacing4),
        Text(
          subtitle,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppTheme.textSecondary,
            fontFamily: AppTheme.fontFamily,
          ),
        ),
        const SizedBox(height: AppTheme.spacing12),
        
        // Color Grid
        Wrap(
          spacing: AppTheme.spacing8,
          runSpacing: AppTheme.spacing8,
          children: predefinedColors.map((predefinedColor) {
            final isSelected = color.value == predefinedColor.value;
            return GestureDetector(
              onTap: () => onChanged(predefinedColor),
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: predefinedColor,
                  borderRadius: BorderRadius.circular(AppTheme.radius12),
                  border: Border.all(
                    color: isSelected ? AppTheme.primaryColor : Colors.transparent,
                    width: isSelected ? 3 : 0,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: isSelected
                    ? const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 20,
                      )
                    : null,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildTypographySection() {
    final settings = ref.watch(themeSettingsProvider);
    final themeNotifier = ref.read(themeProvider.notifier);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radius16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.text_fields, color: AppTheme.primaryColor, size: 24),
                const SizedBox(width: AppTheme.spacing8),
                Text(
                  'Typography',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing16),
            
            // Font Family
            _buildDropdownTile(
              title: 'Font Family',
              subtitle: 'Choose your preferred font',
              value: settings.fontFamily,
              items: const [
                {'value': 'Inter', 'label': 'Inter'},
                {'value': 'Roboto', 'label': 'Roboto'},
                {'value': 'OpenSans', 'label': 'Open Sans'},
                {'value': 'Lato', 'label': 'Lato'},
                {'value': 'Poppins', 'label': 'Poppins'},
              ],
              onChanged: (value) {
                if (value != null) {
                  themeNotifier.updateFontFamily(value);
                }
              },
            ),
            
            const SizedBox(height: AppTheme.spacing16),
            
            // Font Size
            _buildSliderTile(
              title: 'Font Size',
              subtitle: '${settings.fontSize.round()}px',
              value: settings.fontSize,
              min: 12,
              max: 20,
              divisions: 8,
              onChanged: (value) {
                themeNotifier.updateFontSize(value);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAccessibilitySection() {
    final settings = ref.watch(themeSettingsProvider);
    final themeNotifier = ref.read(themeProvider.notifier);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radius16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.accessibility, color: AppTheme.primaryColor, size: 24),
                const SizedBox(width: AppTheme.spacing8),
                Text(
                  'Accessibility',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing16),
            
            _buildSwitchTile(
              title: 'High Contrast',
              subtitle: 'Increase contrast for better visibility',
              value: settings.highContrast,
              onChanged: (value) => themeNotifier.updateHighContrast(value),
              icon: Icons.contrast,
            ),
            
            _buildSwitchTile(
              title: 'Reduce Motion',
              subtitle: 'Minimize animations for motion sensitivity',
              value: settings.reduceMotion,
              onChanged: (value) => themeNotifier.updateReduceMotion(value),
              icon: Icons.motion_photos_pause,
            ),
            
            _buildSwitchTile(
              title: 'Bold Text',
              subtitle: 'Make text bolder for better readability',
              value: settings.boldText,
              onChanged: (value) => themeNotifier.updateBoldText(value),
              icon: Icons.format_bold,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEffectsSection() {
    final settings = ref.watch(themeSettingsProvider);
    final themeNotifier = ref.read(themeProvider.notifier);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radius16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.animation, color: AppTheme.primaryColor, size: 24),
                const SizedBox(width: AppTheme.spacing8),
                Text(
                  'Effects',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing16),
            
            _buildSwitchTile(
              title: 'Enable Animations',
              subtitle: 'Show smooth transitions and animations',
              value: settings.enableAnimations,
              onChanged: (value) => themeNotifier.updateAnimations(value),
              icon: Icons.animation,
            ),
            
            _buildSwitchTile(
              title: 'Haptic Feedback',
              subtitle: 'Provide tactile feedback on interactions',
              value: settings.enableHapticFeedback,
              onChanged: (value) => themeNotifier.updateHapticFeedback(value),
              icon: Icons.vibration,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    IconData? icon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppTheme.spacing16),
      child: Row(
        children: [
          if (icon != null) ...[
            Container(
              padding: const EdgeInsets.all(AppTheme.spacing8),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppTheme.radius8),
              ),
              child: Icon(
                icon,
                color: AppTheme.primaryColor,
                size: 20,
              ),
            ),
            const SizedBox(width: AppTheme.spacing12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppTheme.primaryColor,
            activeTrackColor: AppTheme.primaryColor.withOpacity(0.3),
            inactiveThumbColor: AppTheme.textTertiary,
            inactiveTrackColor: AppTheme.textTertiary.withOpacity(0.3),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownTile({
    required String title,
    required String subtitle,
    required String value,
    required List<Map<String, String>> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
            fontFamily: AppTheme.fontFamily,
          ),
        ),
        const SizedBox(height: AppTheme.spacing4),
        Text(
          subtitle,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppTheme.textSecondary,
            fontFamily: AppTheme.fontFamily,
          ),
        ),
        const SizedBox(height: AppTheme.spacing8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacing12, vertical: AppTheme.spacing8),
          decoration: BoxDecoration(
            border: Border.all(color: AppTheme.textTertiary.withOpacity(0.3)),
            borderRadius: BorderRadius.circular(AppTheme.radius12),
            color: AppTheme.cardColor,
          ),
          child: DropdownButton<String>(
            value: value,
            onChanged: onChanged,
            isExpanded: true,
            underline: Container(),
            items: items.map((item) {
              return DropdownMenuItem(
                value: item['value'],
                child: Text(
                  item['label']!,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildSliderTile({
    required String title,
    required String subtitle,
    required double value,
    required double min,
    required double max,
    required int divisions,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
            fontFamily: AppTheme.fontFamily,
          ),
        ),
        const SizedBox(height: AppTheme.spacing4),
        Text(
          subtitle,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppTheme.textSecondary,
            fontFamily: AppTheme.fontFamily,
          ),
        ),
        const SizedBox(height: AppTheme.spacing12),
        Slider(
          value: value,
          min: min,
          max: max,
          divisions: divisions,
          onChanged: onChanged,
          activeColor: AppTheme.primaryColor,
          inactiveColor: AppTheme.textTertiary.withOpacity(0.3),
          thumbColor: AppTheme.primaryColor,
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    final themeNotifier = ref.read(themeProvider.notifier);

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () => themeNotifier.resetToDefaults(),
            icon: const Icon(Icons.restore, color: Colors.white),
            label: const Text('Reset to Defaults', style: TextStyle(color: Colors.white)),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              padding: const EdgeInsets.symmetric(vertical: AppTheme.spacing16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppTheme.radius12),
              ),
              elevation: 0,
            ),
          ),
        ),
        const SizedBox(height: AppTheme.spacing12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => _showThemePreview(),
            icon: const Icon(Icons.preview),
            label: const Text('Preview Theme'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppTheme.primaryColor,
              side: BorderSide(color: AppTheme.primaryColor),
              padding: const EdgeInsets.symmetric(vertical: AppTheme.spacing16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppTheme.radius12),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildErrorCard(String error) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTheme.spacing12),
      margin: const EdgeInsets.only(top: AppTheme.spacing16),
      decoration: BoxDecoration(
        color: AppTheme.errorColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppTheme.radius12),
        border: Border.all(color: AppTheme.errorColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: AppTheme.errorColor, size: 20),
          const SizedBox(width: AppTheme.spacing8),
          Expanded(
            child: Text(
              error,
              style: TextStyle(
                color: AppTheme.errorColor,
                fontFamily: AppTheme.fontFamily,
              ),
            ),
          ),
          IconButton(
            onPressed: () => ref.read(themeProvider.notifier).clearError(),
            icon: const Icon(Icons.close, size: 16),
            color: AppTheme.errorColor,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  void _showThemePreview() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Theme Preview'),
        content: const Text('This feature will show a preview of your theme changes.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
} 