import 'package:flutter/material.dart';

class SomniaTheme {
  // Core brand colors (consistent across both themes)
  static const Color dreamyPurple = Color(0xFF6A4C93);
  static const Color softPink = Color(0xFFFF99C8);
  static const Color starGold = Color(0xFFFFD700);
  static const Color nebulaViolet = Color(0xFF8B6BAB);
  
  // Dark theme colors
  static const Color cosmicBlack = Color(0xFF050A18);
  static const Color midnightBlue = Color(0xFF0B132B);
  static const Color spaceNavy = Color(0xFF1C2541);
  static const Color starlightWhite = Color(0xFFE2E8F0);
  static const Color moonlitGray = Color(0xFFCBD5E0);
  static const Color crescentYellow = Color(0xFFF9F7D3);
  
  // Light theme colors
  static const Color cloudWhite = Color(0xFFF8F9FA);
  static const Color pearlWhite = Color(0xFFFFFFFF);
  static const Color morningBlue = Color(0xFF2D3748);
  static const Color dawnGray = Color(0xFF4A5568);
  static const Color lavenderMist = Color(0xFFE6E6FA);
  static const Color cottonCandy = Color(0xFFFFF0F5);
  static const Color softLavender = Color(0xFFF0E6FF);
  static const Color sunOrange = Color(0xFFFFB347);
  static const Color skyBlue = Color(0xFF87CEEB);

  // Mood colors for dream entries
  static const Color moodHappy = Color(0xFFFFD700);
  static const Color moodPeaceful = Color(0xFF6A4C93);
  static const Color moodAnxious = Color(0xFFFF6B9D);
  static const Color moodConfusing = Color(0xFFCBD5E0);
  static const Color moodExciting = Color(0xFFFFB347);
  static const Color moodScary = Color(0xFFFF5252);

  static ThemeData lightTheme() {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: cloudWhite,
      primaryColor: dreamyPurple,
      colorScheme: const ColorScheme.light(
        primary: dreamyPurple,
        primaryContainer: Color(0xFF7D5BA6),
        secondary: softPink,
        secondaryContainer: Color(0xFFFFB6D5),
        surface: pearlWhite,
        background: cloudWhite,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: morningBlue,
        onBackground: morningBlue,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: morningBlue),
        titleTextStyle: TextStyle(
          color: morningBlue,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: pearlWhite,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: dreamyPurple, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        hintStyle: const TextStyle(
          color: dawnGray,
          fontSize: 16,
        ),
        labelStyle: const TextStyle(
          color: morningBlue,
          fontSize: 16,
        ),
        floatingLabelStyle: const TextStyle(
          color: dreamyPurple,
          fontSize: 16,
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: morningBlue,
          letterSpacing: -0.5,
          height: 1.2,
        ),
        displayMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          color: morningBlue,
          height: 1.3,
        ),
        displaySmall: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: morningBlue,
          height: 1.4,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: morningBlue,
          height: 1.4,
        ),
        titleMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: morningBlue,
          height: 1.4,
        ),
        titleSmall: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: morningBlue,
          height: 1.4,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: morningBlue,
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: dawnGray,
          height: 1.5,
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: dawnGray,
          height: 1.5,
        ),
        labelLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Colors.white,
          height: 1.4,
        ),
        labelMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.white,
          height: 1.4,
        ),
        labelSmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: Colors.white,
          height: 1.4,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: dreamyPurple,
          foregroundColor: Colors.white,
          elevation: 4,
          shadowColor: dreamyPurple.withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: dreamyPurple,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: dreamyPurple,
          side: const BorderSide(color: dreamyPurple, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      cardTheme: CardTheme(
        color: pearlWhite,
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: EdgeInsets.zero,
      ),
      dialogTheme: DialogTheme(
        backgroundColor: pearlWhite,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        titleTextStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: morningBlue,
        ),
        contentTextStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: dawnGray,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: lavenderMist,
        selectedColor: dreamyPurple,
        disabledColor: dawnGray.withOpacity(0.1),
        labelStyle: const TextStyle(
          color: morningBlue,
          fontWeight: FontWeight.w500,
        ),
        secondaryLabelStyle: const TextStyle(color: Colors.white),
        brightness: Brightness.light,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
      extensions: const <ThemeExtension<dynamic>>[
        SomniaColors(
          starGlow: Color(0xFFFFF9C4),
          moonlight: Color(0xFFE6E6FA),
          dreamCloud: Color(0xFFF0E6FF),
          moodHappy: moodHappy,
          moodPeaceful: moodPeaceful,
          moodAnxious: moodAnxious,
        ),
      ],
    );
  }

  static ThemeData darkTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: cosmicBlack,
      primaryColor: dreamyPurple,
      colorScheme: const ColorScheme.dark(
        primary: dreamyPurple,
        primaryContainer: Color(0xFF8B6BAB),
        secondary: softPink,
        secondaryContainer: Color(0xFFFFB6D5),
        surface: midnightBlue,
        background: cosmicBlack,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: starlightWhite,
        onBackground: starlightWhite,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: starlightWhite),
        titleTextStyle: TextStyle(
          color: starlightWhite,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: spaceNavy.withOpacity(0.8),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: softPink, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        hintStyle: const TextStyle(
          color: moonlitGray,
          fontSize: 16,
        ),
        labelStyle: const TextStyle(
          color: starlightWhite,
          fontSize: 16,
        ),
        floatingLabelStyle: const TextStyle(
          color: softPink,
          fontSize: 16,
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: starlightWhite,
          letterSpacing: -0.5,
          height: 1.2,
        ),
        displayMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          color: starlightWhite,
          height: 1.3,
        ),
        displaySmall: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: starlightWhite,
          height: 1.4,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: starlightWhite,
          height: 1.4,
        ),
        titleMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: starlightWhite,
          height: 1.4,
        ),
        titleSmall: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: starlightWhite,
          height: 1.4,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: starlightWhite,
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: moonlitGray,
          height: 1.5,
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: moonlitGray,
          height: 1.5,
        ),
        labelLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Colors.white,
          height: 1.4,
        ),
        labelMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.white,
          height: 1.4,
        ),
        labelSmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: Colors.white,
          height: 1.4,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: dreamyPurple,
          foregroundColor: Colors.white,
          elevation: 4,
          shadowColor: dreamyPurple.withOpacity(0.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: softPink,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: softPink,
          side: const BorderSide(color: softPink, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      cardTheme: CardTheme(
        color: spaceNavy,
        elevation: 4,
        shadowColor: Colors.black.withOpacity(0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: EdgeInsets.zero,
      ),
      dialogTheme: DialogTheme(
        backgroundColor: midnightBlue,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        titleTextStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: starlightWhite,
        ),
        contentTextStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: moonlitGray,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: spaceNavy.withOpacity(0.6),
        selectedColor: dreamyPurple,
        disabledColor: moonlitGray.withOpacity(0.1),
        labelStyle: const TextStyle(
          color: starlightWhite,
          fontWeight: FontWeight.w500,
        ),
        secondaryLabelStyle: const TextStyle(color: Colors.white),
        brightness: Brightness.dark,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
      extensions: const <ThemeExtension<dynamic>>[
        SomniaColors(
          starGlow: Color(0xFFFFF9C4),
          moonlight: Color(0xFF6A4C93),
          dreamCloud: Color(0xFF1C2541),
          moodHappy: moodHappy,
          moodPeaceful: moodPeaceful,
          moodAnxious: moodAnxious,
        ),
      ],
    );
  }

  // Helper method to get appropriate background gradient based on theme
  static List<Color> getBackgroundGradient(bool isDark) {
    return isDark
        ? const [cosmicBlack, midnightBlue, nebulaViolet]
        : const [lavenderMist, cottonCandy, pearlWhite];
  }

  // Helper method to get card gradient
  static List<Color> getCardGradient(bool isDark) {
    return isDark
        ? const [spaceNavy, Color(0xFF2D1B69)]
        : const [pearlWhite, lavenderMist];
  }

  // Helper method to get app bar gradient
  static List<Color> getAppBarGradient(bool isDark) {
    return isDark
        ? [cosmicBlack.withOpacity(0.8), midnightBlue.withOpacity(0.8)]
        : [cloudWhite.withOpacity(0.8), pearlWhite.withOpacity(0.8)];
  }

  // Helper method to get surface color based on theme
  static Color getSurfaceColor(bool isDark) {
    return isDark ? spaceNavy : pearlWhite;
  }

  // Helper method to get text color based on theme
  static Color getTextColor(bool isDark) {
    return isDark ? starlightWhite : morningBlue;
  }

  // Helper method to get secondary text color based on theme
  static Color getSecondaryTextColor(bool isDark) {
    return isDark ? moonlitGray : dawnGray;
  }

  // Helper method to get interactive color (for icons, highlights)
  static Color getInteractiveColor(bool isDark) {
    return isDark ? softPink : dreamyPurple;
  }

  // Helper method to get mood-specific colors
  static Color getMoodColor(bool isDark, String mood) {
    final moodColors = {
      'happy': moodHappy,
      'peaceful': isDark ? dreamyPurple : softLavender,
      'anxious': moodAnxious,
      'confusing': isDark ? moonlitGray : dawnGray,
      'exciting': moodExciting,
      'scary': moodScary,
    };
    return moodColors[mood] ?? getInteractiveColor(isDark);
  }

  // Helper method to get dream intensity color
  static Color getIntensityColor(bool isDark, int intensity) {
    final colors = isDark
        ? [moonlitGray, softPink, dreamyPurple, nebulaViolet]
        : [dawnGray, sunOrange, dreamyPurple, moodHappy];
    return colors[intensity.clamp(0, colors.length - 1)];
  }
}

// Custom Theme Extension for app-specific colors
class SomniaColors extends ThemeExtension<SomniaColors> {
  const SomniaColors({
    required this.starGlow,
    required this.moonlight,
    required this.dreamCloud,
    required this.moodHappy,
    required this.moodPeaceful,
    required this.moodAnxious,
  });

  final Color starGlow;
  final Color moonlight;
  final Color dreamCloud;
  final Color moodHappy;
  final Color moodPeaceful;
  final Color moodAnxious;

  @override
  ThemeExtension<SomniaColors> copyWith({
    Color? starGlow,
    Color? moonlight,
    Color? dreamCloud,
    Color? moodHappy,
    Color? moodPeaceful,
    Color? moodAnxious,
  }) {
    return SomniaColors(
      starGlow: starGlow ?? this.starGlow,
      moonlight: moonlight ?? this.moonlight,
      dreamCloud: dreamCloud ?? this.dreamCloud,
      moodHappy: moodHappy ?? this.moodHappy,
      moodPeaceful: moodPeaceful ?? this.moodPeaceful,
      moodAnxious: moodAnxious ?? this.moodAnxious,
    );
  }

  @override
  ThemeExtension<SomniaColors> lerp(ThemeExtension<SomniaColors>? other, double t) {
    if (other is! SomniaColors) return this;
    return SomniaColors(
      starGlow: Color.lerp(starGlow, other.starGlow, t)!,
      moonlight: Color.lerp(moonlight, other.moonlight, t)!,
      dreamCloud: Color.lerp(dreamCloud, other.dreamCloud, t)!,
      moodHappy: Color.lerp(moodHappy, other.moodHappy, t)!,
      moodPeaceful: Color.lerp(moodPeaceful, other.moodPeaceful, t)!,
      moodAnxious: Color.lerp(moodAnxious, other.moodAnxious, t)!,
    );
  }
}

// Quick access extension for BuildContext
extension SomniaThemeExtension on BuildContext {
  SomniaColors get somniaColors => Theme.of(this).extension<SomniaColors>()!;
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}