import 'dart:async';

import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/app_assets.dart';
import 'taxi_fare_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  // ข้อมูลผู้พัฒนา (แก้เป็นรหัสนักศึกษาและชื่อของตัวเอง)
  static const String _developerId = 'S6952D10005';
  static const String _developerName = 'Boonwarut Kanyasai';

  static const Color _bgColor = Color(0xFFFDF7FF);
  static const Color _blue = Color(0xFF42A5F5);
  static const Color _yellow = Color(0xFFFFC107);

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // แสดง Splash 3 วินาที แล้วไปหน้า TaxiFareUi
    _timer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const TaxiFareUi()),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size screen = MediaQuery.sizeOf(context);
    // ปรับขนาดตามหน้าจอ เพื่อรองรับมือถือทุกขนาด
    final double shortest = screen.shortestSide;
    final double logoSize = (screen.height * 0.42).clamp(220.0, 460.0);
    final double avatarRadius = (shortest * 0.08).clamp(26.0, 44.0);

    return Scaffold(
      backgroundColor: _bgColor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: constraints.maxWidth,
                  minHeight: constraints.maxHeight,
                ),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        const Spacer(),
                        ClipRect(
                          child: Align(
                            alignment: Alignment.center,
                            // แสดงเฉพาะ 65% ตรงกลางของรูป (ตัดขอบโปร่งใสบน-ล่าง)
                            heightFactor: 0.65,
                            child: Image.asset(
                              AppAssets.logo,
                              height: logoSize,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Taxi Fare Calculator',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.kanit(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: _blue,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'คำนวณค่าโดยสารแท็กซี่',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.kanit(fontSize: 15, color: _blue),
                        ),
                        const SizedBox(height: 28),
                        const SizedBox(
                          width: 40,
                          height: 40,
                          child: CircularProgressIndicator(
                            color: _yellow,
                            strokeWidth: 3,
                          ),
                        ),
                        const Spacer(),
                        const SizedBox(height: 32),
                        CircleAvatar(
                          radius: avatarRadius,
                          backgroundColor: Colors.grey.shade300,
                          backgroundImage: const AssetImage(AppAssets.profile),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'พัฒนาโดย',
                          style: GoogleFonts.kanit(
                            fontSize: 12,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        Text(
                          '$_developerId $_developerName',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.kanit(
                            fontSize: 12,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
