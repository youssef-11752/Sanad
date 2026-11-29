import 'package:material_ui/material_ui.dart';

class AppColors {
  static const Color teal = Color(0xFF00574F);
  static const Color lightTeal = Color(0xFF38B5A4);
  static const Color coral = Color(0xFFF16B5D);
  static const Color red = Color(0xFFC93620);
  static const Color cream = Color(0xFFF7F0DD);
  static const Color card = Color(0xFFFFFBF2);
  static const Color grey = Color(0xFF8A948F);

  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    useMaterial3: false,
    scaffoldBackgroundColor: cream,
    cardColor: card,
    colorScheme: const ColorScheme.light(
      primary: teal,
      secondary: coral,
      surface: card,
      onSurface: Color(0xFF163E3A),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: false,
    scaffoldBackgroundColor: const Color(0xFF14221F),
    cardColor: const Color(0xFF20332F),
    colorScheme: const ColorScheme.dark(
      primary: lightTeal,
      secondary: coral,
      surface: Color(0xFF20332F),
      onSurface: Color(0xFFF4F0E7),
    ),
  );
}
