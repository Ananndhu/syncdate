import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Cinematic Dark Color Palette
  static const Color _backgroundPrimary = Color(0xFF0A0A0F);
  static const Color _backgroundSecondary = Color(0xFF12121A);
  static const Color _backgroundTertiary = Color(0xFF1A1A24);
  static const Color _surfacePrimary = Color(0xFF1E1E2A);
  static const Color _surfaceSecondary = Color(0xFF252535);

  static const Color _accentPrimary = Color(0xFFE94560); // Rose red
  static const Color _accentSecondary = Color(0xFF00F5D4); // Cyan
  static const Color _accentTertiary = Color(0xFFFFD700); // Gold

  static const Color _textPrimary = Color(0xFFFFFFFF);
  static const Color _textSecondary = Color(0xFFB8B8D0);
  static const Color _textMuted = Color(0xFF6E6E8A);

  static const Color _borderPrimary = Color(0xFF2E2E44);
  static const Color _borderAccent = Color(0xFFE94560);

  static const Color _glassWhite = Color(0x1AFFFFFF);
  static const Color _glassAccent = Color(0x1AE94560);

  static ThemeData get darkTheme {
    final baseTextTheme = GoogleFonts.spaceGroteskTextTheme();

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: _backgroundPrimary,

      // Color Scheme
      colorScheme: const ColorScheme.dark(
        primary: _accentPrimary,
        secondary: _accentSecondary,
        tertiary: _accentTertiary,
        surface: _surfacePrimary,
        background: _backgroundPrimary,
        error: Color(0xFFFF4444),
        onPrimary: _textPrimary,
        onSecondary: _backgroundPrimary,
        onSurface: _textPrimary,
        onBackground: _textPrimary,
        onError: _textPrimary,
        outline: _borderPrimary,
        outlineVariant: _borderPrimary,
        shadow: Colors.black,
      ),

      // Text Theme
      textTheme: baseTextTheme.copyWith(
        displayLarge: baseTextTheme.displayLarge?.copyWith(
          color: _textPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
        displayMedium: baseTextTheme.displayMedium?.copyWith(
          color: _textPrimary,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.25,
        ),
        displaySmall: baseTextTheme.displaySmall?.copyWith(
          color: _textPrimary,
          fontWeight: FontWeight.w600,
        ),
        headlineLarge: baseTextTheme.headlineLarge?.copyWith(
          color: _textPrimary,
          fontWeight: FontWeight.w600,
        ),
        headlineMedium: baseTextTheme.headlineMedium?.copyWith(
          color: _textPrimary,
          fontWeight: FontWeight.w500,
        ),
        headlineSmall: baseTextTheme.headlineSmall?.copyWith(
          color: _textPrimary,
          fontWeight: FontWeight.w500,
        ),
        titleLarge: baseTextTheme.titleLarge?.copyWith(
          color: _textPrimary,
          fontWeight: FontWeight.w600,
        ),
        titleMedium: baseTextTheme.titleMedium?.copyWith(
          color: _textPrimary,
          fontWeight: FontWeight.w500,
        ),
        titleSmall: baseTextTheme.titleSmall?.copyWith(
          color: _textSecondary,
          fontWeight: FontWeight.w500,
        ),
        bodyLarge: baseTextTheme.bodyLarge?.copyWith(
          color: _textPrimary,
          fontWeight: FontWeight.w400,
        ),
        bodyMedium: baseTextTheme.bodyMedium?.copyWith(
          color: _textSecondary,
          fontWeight: FontWeight.w400,
        ),
        bodySmall: baseTextTheme.bodySmall?.copyWith(
          color: _textMuted,
          fontWeight: FontWeight.w400,
        ),
        labelLarge: baseTextTheme.labelLarge?.copyWith(
          color: _textPrimary,
          fontWeight: FontWeight.w600,
        ),
        labelMedium: baseTextTheme.labelMedium?.copyWith(
          color: _textSecondary,
          fontWeight: FontWeight.w500,
        ),
        labelSmall: baseTextTheme.labelSmall?.copyWith(
          color: _textMuted,
          fontWeight: FontWeight.w500,
        ),
      ),

      // App Bar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        titleTextStyle: baseTextTheme.titleLarge?.copyWith(
          color: _textPrimary,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: const IconThemeData(color: _textPrimary),
        actionsIconTheme: const IconThemeData(color: _textPrimary),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: _surfacePrimary,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: _borderPrimary, width: 1),
        ),
        margin: const EdgeInsets.all(0),
      ),

      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _accentPrimary,
          foregroundColor: _textPrimary,
          elevation: 0,
          shadowColor: _accentPrimary.withValues(alpha: 0.3),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: baseTextTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ).copyWith(
          overlayColor: WidgetStateProperty.resolveWith<Color?>(
            (states) {
              if (states.contains(WidgetState.pressed)) {
                return _accentPrimary.withValues(alpha: 0.8);
              }
              if (states.contains(WidgetState.hovered)) {
                return _accentPrimary.withValues(alpha: 0.9);
              }
              return null;
            },
          ),
        ),
      ),

      // Outlined Button Theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _textPrimary,
          side: const BorderSide(color: _borderPrimary, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: baseTextTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ).copyWith(
          overlayColor: WidgetStateProperty.resolveWith<Color?>(
            (states) {
              if (states.contains(WidgetState.pressed)) {
                return _glassWhite;
              }
              if (states.contains(WidgetState.hovered)) {
                return _glassWhite;
              }
              return null;
            },
          ),
        ),
      ),

      // Text Button Theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: _accentSecondary,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: baseTextTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _backgroundSecondary,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        hintStyle: baseTextTheme.bodyMedium?.copyWith(color: _textMuted),
        labelStyle: baseTextTheme.bodyMedium?.copyWith(color: _textSecondary),
        floatingLabelStyle: baseTextTheme.bodyMedium?.copyWith(color: _accentPrimary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _borderPrimary, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _borderPrimary, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _accentPrimary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFFF4444), width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFFF4444), width: 2),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _borderPrimary, width: 1),
        ),
      ),

      // Divider Theme
      dividerTheme: DividerThemeData(
        color: _borderPrimary,
        thickness: 1,
        space: 1,
      ),

      // Chip Theme
      chipTheme: ChipThemeData(
        backgroundColor: _surfaceSecondary,
        selectedColor: _accentPrimary.withValues(alpha: 0.2),
        disabledColor: _backgroundSecondary,
        labelStyle: baseTextTheme.labelMedium?.copyWith(color: _textSecondary),
        secondaryLabelStyle: baseTextTheme.labelMedium?.copyWith(color: _textPrimary),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: _borderPrimary),
        ),
        side: const BorderSide(color: _borderPrimary),
      ),

      // Dialog Theme
      dialogTheme: DialogThemeData(
        backgroundColor: _surfacePrimary,
        elevation: 24,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: _borderPrimary, width: 1),
        ),
        titleTextStyle: baseTextTheme.titleLarge?.copyWith(
          color: _textPrimary,
          fontWeight: FontWeight.w600,
        ),
        contentTextStyle: baseTextTheme.bodyMedium?.copyWith(color: _textSecondary),
      ),

      // Bottom Sheet Theme
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: _surfacePrimary,
        elevation: 24,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          side: BorderSide(color: _borderPrimary, width: 1),
        ),
        modalBackgroundColor: _surfacePrimary,
        showDragHandle: true,
        dragHandleColor: _textMuted,
      ),

      // Navigation Bar Theme
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: _backgroundPrimary.withValues(alpha: 0.9),
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        indicatorColor: _accentPrimary.withValues(alpha: 0.15),
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
          if (states.contains(WidgetState.selected)) {
            return baseTextTheme.labelSmall?.copyWith(
              color: _accentPrimary,
              fontWeight: FontWeight.w600,
            ) ?? const TextStyle();
          }
          return baseTextTheme.labelSmall?.copyWith(color: _textMuted) ?? const TextStyle();
        }),
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData>((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: _accentPrimary, size: 24);
          }
          return const IconThemeData(color: _textMuted, size: 24);
        }),
      ),

      // Tab Bar Theme
      tabBarTheme: TabBarThemeData(
        labelColor: _accentPrimary,
        unselectedLabelColor: _textMuted,
        indicatorColor: _accentPrimary,
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: baseTextTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
        unselectedLabelStyle: baseTextTheme.labelLarge?.copyWith(fontWeight: FontWeight.w400),
        dividerColor: Colors.transparent,
      ),

      // Slider Theme
      sliderTheme: SliderThemeData(
        activeTrackColor: _accentPrimary,
        inactiveTrackColor: _borderPrimary,
        thumbColor: _accentPrimary,
        overlayColor: _accentPrimary.withValues(alpha: 0.2),
        valueIndicatorColor: _accentPrimary,
        valueIndicatorTextStyle: baseTextTheme.labelSmall?.copyWith(color: _textPrimary),
        trackHeight: 4,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
        overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
      ),

      // Progress Indicator Theme
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: _accentPrimary,
        linearTrackColor: _borderPrimary,
        circularTrackColor: _borderPrimary,
      ),

      // Snack Bar Theme
      snackBarTheme: SnackBarThemeData(
        backgroundColor: _surfaceSecondary,
        contentTextStyle: baseTextTheme.bodyMedium?.copyWith(color: _textPrimary),
        actionTextColor: _accentSecondary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 8,
      ),

      // Tooltip Theme
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: _surfaceSecondary,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _borderPrimary),
        ),
        textStyle: baseTextTheme.bodySmall?.copyWith(color: _textSecondary),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      ),

      // Extensions
      extensions: [
        GlassmorphismColors(
          glassWhite: _glassWhite,
          glassAccent: _glassAccent,
          glassBorder: _borderPrimary,
        ),
      ],
    );
  }

  // Glassmorphism helper
  static BoxDecoration glassCard({
    double blur = 20,
    double opacity = 0.1,
    Color? borderColor,
    BorderRadius? borderRadius,
  }) {
    return BoxDecoration(
      borderRadius: borderRadius ?? BorderRadius.circular(20),
      border: Border.all(
        color: borderColor ?? _borderPrimary,
        width: 1,
      ),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withValues(alpha: opacity),
          Colors.white.withValues(alpha: opacity * 0.5),
        ],
      ),
    );
  }

  static BoxDecoration glassCardAccent({
    double blur = 20,
    double opacity = 0.15,
    BorderRadius? borderRadius,
  }) {
    return BoxDecoration(
      borderRadius: borderRadius ?? BorderRadius.circular(20),
      border: Border.all(
        color: _borderAccent.withValues(alpha: 0.5),
        width: 1,
      ),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          _accentPrimary.withValues(alpha: opacity),
          _accentPrimary.withValues(alpha: opacity * 0.3),
        ],
      ),
    );
  }
}

class GlassmorphismColors extends ThemeExtension<GlassmorphismColors> {
  final Color glassWhite;
  final Color glassAccent;
  final Color glassBorder;

  const GlassmorphismColors({
    required this.glassWhite,
    required this.glassAccent,
    required this.glassBorder,
  });

  @override
  GlassmorphismColors copyWith({
    Color? glassWhite,
    Color? glassAccent,
    Color? glassBorder,
  }) {
    return GlassmorphismColors(
      glassWhite: glassWhite ?? this.glassWhite,
      glassAccent: glassAccent ?? this.glassAccent,
      glassBorder: glassBorder ?? this.glassBorder,
    );
  }

  @override
  GlassmorphismColors lerp(ThemeExtension<GlassmorphismColors>? other, double t) {
    if (other is! GlassmorphismColors) return this;
    return GlassmorphismColors(
      glassWhite: Color.lerp(glassWhite, other.glassWhite, t)!,
      glassAccent: Color.lerp(glassAccent, other.glassAccent, t)!,
      glassBorder: Color.lerp(glassBorder, other.glassBorder, t)!,
    );
  }
}