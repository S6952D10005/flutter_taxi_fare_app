import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'views/splash_screen_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Taxi Fare Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(textTheme: GoogleFonts.kanitTextTheme()),
      home: const SplashScreenUi(),
    );
  }
}
