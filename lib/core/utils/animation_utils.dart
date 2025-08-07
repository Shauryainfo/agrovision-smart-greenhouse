import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AnimationUtils {
  // Page transition animations
  static PageRouteBuilder<T> createPageRoute<T>({
    required Widget page,
    RouteSettings? settings,
  }) {
    return PageRouteBuilder<T>(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOutCubic;

        var tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
      transitionDuration: AppTheme.mediumAnimation,
    );
  }

  // Fade transition for dialogs
  static PageRouteBuilder<T> createFadeRoute<T>({
    required Widget page,
    RouteSettings? settings,
  }) {
    return PageRouteBuilder<T>(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      transitionDuration: AppTheme.fastAnimation,
    );
  }

  // Scale transition for modals
  static PageRouteBuilder<T> createScaleRoute<T>({
    required Widget page,
    RouteSettings? settings,
  }) {
    return PageRouteBuilder<T>(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return ScaleTransition(
          scale: animation,
          child: child,
        );
      },
      transitionDuration: AppTheme.mediumAnimation,
    );
  }

  // Animated container for cards
  static Widget animatedCard({
    required Widget child,
    required bool isSelected,
    VoidCallback? onTap,
    EdgeInsetsGeometry? margin,
    EdgeInsetsGeometry? padding,
  }) {
    return AnimatedContainer(
      duration: AppTheme.fastAnimation,
      curve: AppTheme.fastCurve,
      margin: margin ?? const EdgeInsets.all(AppTheme.spacing8),
      padding: padding ?? const EdgeInsets.all(AppTheme.spacing16),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primaryColor.withOpacity(0.1) : null,
        borderRadius: BorderRadius.circular(AppTheme.radius16),
        border: isSelected
            ? Border.all(color: AppTheme.primaryColor, width: 2)
            : null,
      ),
      child: GestureDetector(
        onTap: onTap,
        child: child,
      ),
    );
  }

  // Animated button with ripple effect
  static Widget animatedButton({
    required Widget child,
    required VoidCallback onPressed,
    bool isLoading = false,
    Color? backgroundColor,
    EdgeInsetsGeometry? padding,
    double? borderRadius,
  }) {
    return AnimatedContainer(
      duration: AppTheme.fastAnimation,
      curve: AppTheme.fastCurve,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(borderRadius ?? AppTheme.radius12),
          child: Container(
            padding: padding ?? const EdgeInsets.all(AppTheme.spacing16),
            decoration: BoxDecoration(
              gradient: backgroundColor != null
                  ? null
                  : AppTheme.primaryGradient,
              color: backgroundColor,
              borderRadius: BorderRadius.circular(borderRadius ?? AppTheme.radius12),
            ),
            child: AnimatedSwitcher(
              duration: AppTheme.fastAnimation,
              child: isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : child,
            ),
          ),
        ),
      ),
    );
  }

  // Animated list item
  static Widget animatedListItem({
    required Widget child,
    required int index,
    bool animate = true,
  }) {
    if (!animate) return child;
    
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 300 + (index * 50)),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: AppTheme.mediumCurve,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 50 * (1 - value)),
          child: Opacity(
            opacity: value,
            child: child,
          ),
        );
      },
      child: child,
    );
  }

  // Animated counter
  static Widget animatedCounter({
    required int value,
    required TextStyle style,
    String? prefix,
    String? suffix,
  }) {
    return TweenAnimationBuilder<double>(
      duration: AppTheme.fastAnimation,
      tween: Tween(begin: 0, end: value.toDouble()),
      curve: AppTheme.fastCurve,
      builder: (context, animatedValue, child) {
        return Text(
          '${prefix ?? ''}${animatedValue.toInt()}${suffix ?? ''}',
          style: style,
        );
      },
    );
  }

  // Animated progress indicator
  static Widget animatedProgress({
    required double value,
    required double maxValue,
    Color? color,
    double height = 8,
    double borderRadius = 4,
  }) {
    return TweenAnimationBuilder<double>(
      duration: AppTheme.mediumAnimation,
      tween: Tween(begin: 0, end: value / maxValue),
      curve: AppTheme.mediumCurve,
      builder: (context, animatedValue, child) {
        return Container(
          height: height,
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.2),
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: animatedValue,
            child: Container(
              decoration: BoxDecoration(
                gradient: color != null
                    ? null
                    : AppTheme.primaryGradient,
                color: color,
                borderRadius: BorderRadius.circular(borderRadius),
              ),
            ),
          ),
        );
      },
    );
  }

  // Animated icon
  static Widget animatedIcon({
    required IconData icon,
    required bool isActive,
    double size = 24,
    Color? color,
    VoidCallback? onTap,
  }) {
    return AnimatedContainer(
      duration: AppTheme.fastAnimation,
      curve: AppTheme.fastCurve,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedScale(
          duration: AppTheme.fastAnimation,
          scale: isActive ? 1.1 : 1.0,
          child: Icon(
            icon,
            size: size,
            color: color ?? (isActive ? AppTheme.primaryColor : AppTheme.textSecondary),
          ),
        ),
      ),
    );
  }

  // Animated text
  static Widget animatedText({
    required String text,
    required TextStyle style,
    bool animate = true,
  }) {
    if (!animate) return Text(text, style: style);
    
    return TweenAnimationBuilder<double>(
      duration: AppTheme.fastAnimation,
      tween: Tween(begin: 0.0, end: 1.0),
      curve: AppTheme.fastCurve,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 10 * (1 - value)),
            child: Text(text, style: style),
          ),
        );
      },
    );
  }

  // Shimmer loading effect
  static Widget shimmer({
    required Widget child,
    bool isLoading = false,
  }) {
    if (!isLoading) return child;
    
    return ShaderMask(
      shaderCallback: (bounds) {
        return LinearGradient(
          colors: [
            Colors.grey.withOpacity(0.3),
            Colors.grey.withOpacity(0.1),
            Colors.grey.withOpacity(0.3),
          ],
          stops: const [0.0, 0.5, 1.0],
          begin: const Alignment(-1.0, -1.0),
          end: const Alignment(1.0, 1.0),
        ).createShader(bounds);
      },
      child: child,
    );
  }

  // Pulse animation for notifications
  static Widget pulse({
    required Widget child,
    bool isActive = false,
  }) {
    return AnimatedBuilder(
      animation: AlwaysStoppedAnimation(isActive ? 1.0 : 0.0),
      builder: (context, child) {
        return Transform.scale(
          scale: isActive ? 1.0 + (0.1 * (DateTime.now().millisecondsSinceEpoch % 1000) / 1000) : 1.0,
          child: child,
        );
      },
      child: child,
    );
  }

  // Hover effect for web
  static Widget hoverEffect({
    required Widget child,
    Color? hoverColor,
    Duration? duration,
  }) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: duration ?? AppTheme.fastAnimation,
        curve: AppTheme.fastCurve,
        child: child,
      ),
    );
  }
}

// Custom page transitions
class SlidePageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;
  final SlideDirection direction;

  SlidePageRoute({
    required this.page,
    this.direction = SlideDirection.right,
    RouteSettings? settings,
  }) : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            Offset begin;
            switch (direction) {
              case SlideDirection.right:
                begin = const Offset(1.0, 0.0);
                break;
              case SlideDirection.left:
                begin = const Offset(-1.0, 0.0);
                break;
              case SlideDirection.up:
                begin = const Offset(0.0, 1.0);
                break;
              case SlideDirection.down:
                begin = const Offset(0.0, -1.0);
                break;
            }

            const end = Offset.zero;
            const curve = Curves.easeInOutCubic;

            var tween = Tween(begin: begin, end: end).chain(
              CurveTween(curve: curve),
            );

            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
          transitionDuration: AppTheme.mediumAnimation,
          settings: settings,
        );
}

enum SlideDirection {
  left,
  right,
  up,
  down,
} 