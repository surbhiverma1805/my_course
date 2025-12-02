import 'package:my_course/exports/exports.dart';

class MyThemes {
  static final darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: GoogleFonts.poppins().fontFamily,
    scaffoldBackgroundColor: AppColors.appDarkPurpleColor,
    textTheme: TextTheme(
        titleLarge: GoogleFonts.poppins(
          fontSize: 25,
          color: Colors.white,
        ),
        titleMedium: GoogleFonts.poppins(
          fontSize: 15,
          color: Colors.white,
        ),
        titleSmall: GoogleFonts.poppins(
          fontSize: 16,
          color: Colors.white,
        ),
        displayMedium: GoogleFonts.poppins(
          fontSize: 26,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        displayLarge: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        headlineLarge: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w800,
        ),
        headlineSmall: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 12,
        ),
        bodyLarge: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        bodySmall: GoogleFonts.poppins()),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white, // Button color
        foregroundColor: AppColors.appDarkPurpleColor,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: AppColors.appDarkPurpleColor,
        )),
    checkboxTheme: const CheckboxThemeData(
      side: BorderSide(color: Colors.white),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.deepOrange,
      unselectedItemColor: Colors.grey,
      elevation: 20,
      backgroundColor: Colors.blue,
    ),
  );

  static final lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: GoogleFonts.poppins().fontFamily,
    scaffoldBackgroundColor: AppColors.appLightPurpleColor,
    textTheme: TextTheme(
        titleLarge: GoogleFonts.poppins(
          fontSize: 25,
          color: Colors.white,
        ),
        titleMedium: GoogleFonts.poppins(
          fontSize: 15,
          color: Colors.white,
        ),
        titleSmall: GoogleFonts.poppins(
          fontSize: 16,
          color: Colors.white,
        ),
        displayMedium: GoogleFonts.poppins(
          fontSize: 26,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        displayLarge: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        headlineLarge: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w800,
        ),
        headlineSmall: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 12,
        ),
        bodyLarge: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        bodySmall: GoogleFonts.poppins()),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white, // Button color
        foregroundColor: AppColors.appDarkPurpleColor,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: AppColors.appDarkPurpleColor,
        )),
    checkboxTheme: const CheckboxThemeData(
      side: BorderSide(color: Colors.white),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.deepOrange,
      unselectedItemColor: Colors.grey,
      elevation: 20,
      backgroundColor: Colors.blue,
    ),
  );
}
