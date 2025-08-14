import 'package:flutter/material.dart';
import 'constants.dart';

// Updated Color Palette based on your portfolio image
class PortfolioColors {
  // Primary purple/magenta colors from your image
  static const Color primaryPurple = Color(0xFF8B2FD6);
  static const Color deepPurple = Color(0xFF6A1B9A);
  static const Color vibrantPink = Color(0xFFE91E63);
  static const Color neonGreen = Color(0xFF00FF88);
  static const Color brightYellow = Color(0xFFFFEB3B);
  
  // Gradient colors
  static const Color gradientStart = Color(0xFF8B2FD6);
  static const Color gradientMiddle = Color(0xFFAB47BC);
  static const Color gradientEnd = Color(0xFFE91E63);
  
  // Background colors
  static const Color lightBackground = Color(0xFFF8F9FA);
  static const Color darkBackground = Color(0xFF0D1117);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF161B22);
  
  // Text colors
  static const Color textLight = Color(0xFF2D3748);
  static const Color textDark = Color(0xFFF7FAFC);
  static const Color textSecondaryLight = Color(0xFF718096);
  static const Color textSecondaryDark = Color(0xFFA0AEC0);
}

// Enhanced Light Theme
ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  
  // Color Scheme based on your portfolio
  colorScheme: const ColorScheme.light(
    primary: PortfolioColors.primaryPurple,
    secondary: PortfolioColors.vibrantPink,
    tertiary: PortfolioColors.neonGreen,
    surface: PortfolioColors.cardLight,
    background: PortfolioColors.lightBackground,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: PortfolioColors.textLight,
    onBackground: PortfolioColors.textLight,
  ),
  
  primaryColor: PortfolioColors.primaryPurple,
  scaffoldBackgroundColor: PortfolioColors.lightBackground,
  
  // App Bar Theme
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    scrolledUnderElevation: 0,
    iconTheme: IconThemeData(color: PortfolioColors.primaryPurple),
    titleTextStyle: TextStyle(
      color: PortfolioColors.textLight,
      fontSize: 20,
      fontWeight: FontWeight.w600,
      fontFamily: 'Poppins',
    ),
  ),
  
  // Card Theme
  cardTheme: CardThemeData(
    elevation: 0,
    color: PortfolioColors.cardLight,
    shadowColor: PortfolioColors.primaryPurple.withOpacity(0.1),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(
        color: PortfolioColors.primaryPurple.withOpacity(0.1),
        width: 1,
      ),
    ),
  ),
  
  // Enhanced Text Theme
  textTheme: TextTheme(
    displayLarge: kHeadingStyle.copyWith(
      color: PortfolioColors.textLight,
      fontSize: 57,
      fontWeight: FontWeight.w800,
    ),
    displayMedium: kHeadingStyle.copyWith(
      color: PortfolioColors.textLight,
      fontSize: 45,
      fontWeight: FontWeight.w700,
    ),
    displaySmall: kHeadingStyle.copyWith(
      color: PortfolioColors.textLight,
      fontSize: 36,
      fontWeight: FontWeight.w600,
    ),
    headlineLarge: kHeadingStyle.copyWith(
      color: PortfolioColors.textLight,
      fontSize: 32,
      fontWeight: FontWeight.w600,
    ),
    headlineMedium: kHeadingStyle.copyWith(
      color: PortfolioColors.textLight,
      fontSize: 28,
      fontWeight: FontWeight.w500,
    ),
    headlineSmall: kHeadingStyle.copyWith(
      color: PortfolioColors.textLight,
      fontSize: 24,
      fontWeight: FontWeight.w500,
    ),
    titleLarge: const TextStyle(
      color: PortfolioColors.textLight,
      fontSize: 22,
      fontWeight: FontWeight.w600,
      fontFamily: 'Poppins',
    ),
    titleMedium: const TextStyle(
      color: PortfolioColors.textLight,
      fontSize: 16,
      fontWeight: FontWeight.w500,
      fontFamily: 'Poppins',
    ),
    titleSmall: const TextStyle(
      color: PortfolioColors.textLight,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      fontFamily: 'Poppins',
    ),
    bodyLarge: const TextStyle(
      color: PortfolioColors.textLight,
      fontSize: 16,
      fontWeight: FontWeight.w400,
      fontFamily: 'Poppins',
      height: 1.5,
    ),
    bodyMedium: const TextStyle(
      color: PortfolioColors.textLight,
      fontSize: 14,
      fontWeight: FontWeight.w400,
      fontFamily: 'Poppins',
      height: 1.4,
    ),
    bodySmall: const TextStyle(
      color: PortfolioColors.textSecondaryLight,
      fontSize: 12,
      fontWeight: FontWeight.w400,
      fontFamily: 'Poppins',
      height: 1.3,
    ),
    labelLarge: const TextStyle(
      color: PortfolioColors.textLight,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      fontFamily: 'Poppins',
    ),
    labelMedium: const TextStyle(
      color: PortfolioColors.textLight,
      fontSize: 12,
      fontWeight: FontWeight.w500,
      fontFamily: 'Poppins',
    ),
    labelSmall: const TextStyle(
      color: PortfolioColors.textSecondaryLight,
      fontSize: 11,
      fontWeight: FontWeight.w500,
      fontFamily: 'Poppins',
    ),
  ),
  
  // Elevated Button Theme
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: PortfolioColors.primaryPurple,
      foregroundColor: Colors.white,
      elevation: 0,
      shadowColor: PortfolioColors.primaryPurple.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      textStyle: const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),
  
  // Outlined Button Theme
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: PortfolioColors.primaryPurple,
      side: const BorderSide(color: PortfolioColors.primaryPurple, width: 2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      textStyle: const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),
  
  // Input Decoration Theme
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: PortfolioColors.cardLight,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: PortfolioColors.primaryPurple.withOpacity(0.3)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: PortfolioColors.primaryPurple.withOpacity(0.3)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: PortfolioColors.primaryPurple, width: 2),
    ),
    labelStyle: const TextStyle(
      color: PortfolioColors.textSecondaryLight,
      fontFamily: 'Poppins',
    ),
    hintStyle: const TextStyle(
      color: PortfolioColors.textSecondaryLight,
      fontFamily: 'Poppins',
    ),
  ),
  
  // Icon Theme
  iconTheme: const IconThemeData(
    color: PortfolioColors.primaryPurple,
    size: 24,
  ),
  
  // Divider Theme
  dividerTheme: DividerThemeData(
    color: PortfolioColors.primaryPurple.withOpacity(0.2),
    thickness: 1,
  ),
);

// Enhanced Dark Theme
ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  
  // Dark Color Scheme
  colorScheme: const ColorScheme.dark(
    primary: PortfolioColors.vibrantPink,
    secondary: PortfolioColors.neonGreen,
    tertiary: PortfolioColors.brightYellow,
    surface: PortfolioColors.cardDark,
    background: PortfolioColors.darkBackground,
    onPrimary: Colors.white,
    onSecondary: Colors.black,
    onSurface: PortfolioColors.textDark,
    onBackground: PortfolioColors.textDark,
  ),
  
  primaryColor: PortfolioColors.vibrantPink,
  scaffoldBackgroundColor: PortfolioColors.darkBackground,
  
  // Dark App Bar Theme
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    scrolledUnderElevation: 0,
    iconTheme: IconThemeData(color: PortfolioColors.vibrantPink),
    titleTextStyle: TextStyle(
      color: PortfolioColors.textDark,
      fontSize: 20,
      fontWeight: FontWeight.w600,
      fontFamily: 'Poppins',
    ),
  ),
  
  // Dark Card Theme
  cardTheme: CardThemeData(
    elevation: 0,
    color: PortfolioColors.cardDark,
    shadowColor: PortfolioColors.vibrantPink.withOpacity(0.2),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(
        color: PortfolioColors.vibrantPink.withOpacity(0.2),
        width: 1,
      ),
    ),
  ),
  
  // Dark Text Theme
  textTheme: TextTheme(
    displayLarge: kHeadingStyle.copyWith(
      color: PortfolioColors.textDark,
      fontSize: 57,
      fontWeight: FontWeight.w800,
    ),
    displayMedium: kHeadingStyle.copyWith(
      color: PortfolioColors.textDark,
      fontSize: 45,
      fontWeight: FontWeight.w700,
    ),
    displaySmall: kHeadingStyle.copyWith(
      color: PortfolioColors.textDark,
      fontSize: 36,
      fontWeight: FontWeight.w600,
    ),
    headlineLarge: kHeadingStyle.copyWith(
      color: PortfolioColors.textDark,
      fontSize: 32,
      fontWeight: FontWeight.w600,
    ),
    headlineMedium: kHeadingStyle.copyWith(
      color: PortfolioColors.textDark,
      fontSize: 28,
      fontWeight: FontWeight.w500,
    ),
    headlineSmall: kHeadingStyle.copyWith(
      color: PortfolioColors.textDark,
      fontSize: 24,
      fontWeight: FontWeight.w500,
    ),
    titleLarge: const TextStyle(
      color: PortfolioColors.textDark,
      fontSize: 22,
      fontWeight: FontWeight.w600,
      fontFamily: 'Poppins',
    ),
    titleMedium: const TextStyle(
      color: PortfolioColors.textDark,
      fontSize: 16,
      fontWeight: FontWeight.w500,
      fontFamily: 'Poppins',
    ),
    titleSmall: const TextStyle(
      color: PortfolioColors.textDark,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      fontFamily: 'Poppins',
    ),
    bodyLarge: const TextStyle(
      color: PortfolioColors.textDark,
      fontSize: 16,
      fontWeight: FontWeight.w400,
      fontFamily: 'Poppins',
      height: 1.5,
    ),
    bodyMedium: const TextStyle(
      color: PortfolioColors.textDark,
      fontSize: 14,
      fontWeight: FontWeight.w400,
      fontFamily: 'Poppins',
      height: 1.4,
    ),
    bodySmall: const TextStyle(
      color: PortfolioColors.textSecondaryDark,
      fontSize: 12,
      fontWeight: FontWeight.w400,
      fontFamily: 'Poppins',
      height: 1.3,
    ),
    labelLarge: const TextStyle(
      color: PortfolioColors.textDark,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      fontFamily: 'Poppins',
    ),
    labelMedium: const TextStyle(
      color: PortfolioColors.textDark,
      fontSize: 12,
      fontWeight: FontWeight.w500,
      fontFamily: 'Poppins',
    ),
    labelSmall: const TextStyle(
      color: PortfolioColors.textSecondaryDark,
      fontSize: 11,
      fontWeight: FontWeight.w500,
      fontFamily: 'Poppins',
    ),
  ),
  
  // Dark Elevated Button Theme
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: PortfolioColors.vibrantPink,
      foregroundColor: Colors.white,
      elevation: 0,
      shadowColor: PortfolioColors.vibrantPink.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      textStyle: const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),
  
  // Dark Outlined Button Theme
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: PortfolioColors.vibrantPink,
      side: const BorderSide(color: PortfolioColors.vibrantPink, width: 2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      textStyle: const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),
  
  // Dark Input Decoration Theme
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: PortfolioColors.cardDark,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: PortfolioColors.vibrantPink.withOpacity(0.3)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: PortfolioColors.vibrantPink.withOpacity(0.3)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: PortfolioColors.vibrantPink, width: 2),
    ),
    labelStyle: const TextStyle(
      color: PortfolioColors.textSecondaryDark,
      fontFamily: 'Poppins',
    ),
    hintStyle: const TextStyle(
      color: PortfolioColors.textSecondaryDark,
      fontFamily: 'Poppins',
    ),
  ),
  
  // Dark Icon Theme
  iconTheme: const IconThemeData(
    color: PortfolioColors.vibrantPink,
    size: 24,
  ),
  
  // Dark Divider Theme
  dividerTheme: DividerThemeData(
    color: PortfolioColors.vibrantPink.withOpacity(0.2),
    thickness: 1,
  ),
);

// Enhanced Theme Provider with gradient support
class ThemeProvider with ChangeNotifier {
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  ThemeData get currentTheme => _isDarkMode ? darkTheme : lightTheme;

  // Get gradient colors based on current theme
  List<Color> get primaryGradient => [
    PortfolioColors.gradientStart,
    PortfolioColors.gradientMiddle,
    PortfolioColors.gradientEnd,
  ];

  // Get accent color based on theme
  Color get accentColor => _isDarkMode 
    ? PortfolioColors.neonGreen 
    : PortfolioColors.brightYellow;

  // Get card gradient for special effects
  List<Color> get cardGradient => _isDarkMode
    ? [
        PortfolioColors.cardDark,
        PortfolioColors.vibrantPink.withOpacity(0.05),
      ]
    : [
        PortfolioColors.cardLight,
        PortfolioColors.primaryPurple.withOpacity(0.03),
      ];

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void setTheme(bool isDark) {
    _isDarkMode = isDark;
    notifyListeners();
  }
}

// Helper class for consistent gradient usage
class PortfolioGradients {
  static LinearGradient primaryGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      PortfolioColors.gradientStart,
      PortfolioColors.gradientMiddle,
      PortfolioColors.gradientEnd,
    ],
  );

  static LinearGradient backgroundGradient(bool isDark) => LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: isDark
      ? [
          PortfolioColors.darkBackground,
          PortfolioColors.vibrantPink.withOpacity(0.02),
          PortfolioColors.darkBackground,
        ]
      : [
          PortfolioColors.lightBackground,
          PortfolioColors.primaryPurple.withOpacity(0.02),
          PortfolioColors.lightBackground,
        ],
  );

  static LinearGradient buttonGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      PortfolioColors.primaryPurple,
      PortfolioColors.vibrantPink,
    ],
  );

  static LinearGradient textGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      PortfolioColors.primaryPurple,
      PortfolioColors.vibrantPink,
    ],
  );
}