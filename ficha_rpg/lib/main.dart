import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'controllers/sheet_controller.dart';
import 'pages/home_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => SheetController())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTextTheme = ThemeData.dark().textTheme;

    return MaterialApp(
      title: 'Ficha RPG - Eras Caeshyr',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(
          0xFF1A110B,
        ), // Fundo madeira muito escura
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFD4AF37), // Dourado medieval
          secondary: Color(0xFF8B4513), // Marrom sela
          surface: Color(0xFF2B1D14), // Marrom papiro/couro para os cards
        ),
        textTheme: GoogleFonts.cinzelTextTheme(baseTextTheme).apply(
          bodyColor: const Color(0xFFE8DCC2), // Cor de osso/papiro
          displayColor: const Color(0xFFD4AF37),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xFF120B07),
          titleTextStyle: GoogleFonts.cinzel(
            color: const Color(0xFFD4AF37),
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: const IconThemeData(color: Color(0xFFD4AF37)),
        ),
        cardTheme: CardThemeData(
          color: const Color(
            0xDD2B1D14,
          ), // Marrom papiro super escuro com ~85% opacidade
          elevation: 4,
          shadowColor: Colors.black,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xEE120B07), // Leve transparência
          selectedItemColor: Color(0xFFD4AF37),
          unselectedItemColor: Colors.grey,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
} // placeholder to match closing brace
