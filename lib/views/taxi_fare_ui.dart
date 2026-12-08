import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/app_assets.dart';
import '../utils/taxi_fare_calculator.dart';

class TaxiFareUi extends StatefulWidget {
  const TaxiFareUi({super.key});

  @override
  State<TaxiFareUi> createState() => _TaxiFareUiState();
}

class _TaxiFareUiState extends State<TaxiFareUi> {
  static const Color _bgColor = Color(0xFFFDF7FF);
  static const Color _yellow = Color(0xFFFFC107);
  static const Color _grey = Color(0xFF9E9E9E);
  static const Color _resultBg = Color(0xFFFFECB3);
  static const Color _red = Color(0xFFF44336);

  final TextEditingController _distanceCtrl = TextEditingController();
  final TextEditingController _trafficCtrl = TextEditingController();

  double _fare = 0;

  // ข้อความ Error ใต้ช่องกรอก (null = ไม่มี Error)
  String? _distanceError;
  String? _trafficError;

  @override
  void dispose() {
    _distanceCtrl.dispose();
    _trafficCtrl.dispose();
    super.dispose();
  }

  void _showWarning(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: _red,
          content: Row(
            children: [
              const Icon(Icons.warning_amber_rounded, color: Colors.yellow),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  message,
                  style: GoogleFonts.kanit(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      );
  }

  void _calculate() {
    FocusScope.of(context).unfocus();

    final String distanceText = _distanceCtrl.text.trim();
    final String trafficText = _trafficCtrl.text.trim();

    final double? distance = double.tryParse(distanceText);
    final double? traffic = double.tryParse(trafficText);

    // ตรวจสอบทีละช่อง แล้วแสดง Error ใต้ช่องที่กรอกไม่ถูกต้อง
    setState(() {
      if (distanceText.isEmpty) {
        _distanceError = 'กรุณากรอกระยะทาง';
      } else if (distance == null) {
        _distanceError = 'กรุณากรอกระยะทางเป็นตัวเลข';
      } else {
        _distanceError = null;
      }

      if (trafficText.isEmpty) {
        _trafficError = 'กรุณากรอกเวลารถติด (ถ้าไม่ติดให้ใส่ 0)';
      } else if (traffic == null) {
        _trafficError = 'กรุณากรอกเวลารถติดเป็นตัวเลข';
      } else {
        _trafficError = null;
      }
    });

    if (distance == null || traffic == null) {
      _showWarning('กรุณากรอกข้อมูลให้ครบถ้วน');
      return;
    }

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    setState(() {
      _fare = TaxiFareCalculator.totalFare(distance, traffic);
    });
  }

  void _cancel() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    setState(() {
      _distanceCtrl.clear();
      _trafficCtrl.clear();
      _distanceError = null;
      _trafficError = null;
      _fare = 0;
    });
  }

  Widget _label(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style: GoogleFonts.kanit(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _inputField(
    TextEditingController controller,
    String hint,
    String? errorText,
    VoidCallback onChanged,
  ) {
    return TextField(
      controller: controller,
      // พิมพ์แก้เมื่อไหร่ ให้ Error ของช่องนั้นหายไป
      onChanged: (_) => onChanged(),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
      ],
      style: GoogleFonts.kanit(fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.kanit(fontSize: 14, color: Colors.grey.shade600),
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 16,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: _yellow, width: 2),
        ),
        // Error ใต้ช่องกรอก: ขอบสีแดง + ไอคอน + ข้อความสีแดง
        errorText: errorText,
        errorStyle: GoogleFonts.kanit(fontSize: 12, color: _red),
        suffixIcon: errorText == null
            ? null
            : const Icon(Icons.error_outline, color: _red),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: _red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: _red, width: 2),
        ),
      ),
    );
  }

  Widget _button(String text, Color color, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          text,
          style: GoogleFonts.kanit(fontSize: 15, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Size screen = MediaQuery.sizeOf(context);
    // ขนาดโลโก้ปรับตามความสูงหน้าจอ
    final double logoSize = (screen.height * 0.28).clamp(180.0, 340.0);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: _bgColor,
        appBar: AppBar(
          backgroundColor: _yellow,
          centerTitle: true,
          title: Text(
            'Taxi Fare',
            style: GoogleFonts.kanit(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Center(
              // จำกัดความกว้างสูงสุด เพื่อให้สวยงามทั้งจอเล็กและจอใหญ่ (แท็บเล็ต)
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    ClipRect(
                      child: Align(
                        alignment: Alignment.center,
                        // แสดงเฉพาะ 65% ตรงกลางของรูป (ตัดขอบโปร่งใสบน-ล่าง)
                        heightFactor: 0.65,
                        child: Image.asset(AppAssets.logo, height: logoSize),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      'คำนวณค่าโดยสารแท็กซี่',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.kanit(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _label('ระยะทาง (กิโลเมตร) 🚖'),
                    _inputField(
                      _distanceCtrl,
                      'กรุณากรอกระยะทาง',
                      _distanceError,
                      () {
                        if (_distanceError != null) {
                          setState(() => _distanceError = null);
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    _label('เวลารถติด (นาที) ⏰'),
                    _inputField(
                      _trafficCtrl,
                      'กรุณากรอกเวลารถติด',
                      _trafficError,
                      () {
                        if (_trafficError != null) {
                          setState(() => _trafficError = null);
                        }
                      },
                    ),
                    const SizedBox(height: 24),
                    _button('คำนวณค่าโดยสาร', _yellow, _calculate),
                    const SizedBox(height: 12),
                    _button('ยกเลิก', _grey, _cancel),
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      decoration: BoxDecoration(
                        color: _resultBg,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'ค่าโดยสารแท็กซี่',
                            style: GoogleFonts.kanit(fontSize: 14),
                          ),
                          const SizedBox(height: 4),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              _fare.toStringAsFixed(2),
                              style: GoogleFonts.kanit(
                                fontSize: 36,
                                fontWeight: FontWeight.w600,
                                color: _red,
                              ),
                            ),
                          ),
                          Text('บาท', style: GoogleFonts.kanit(fontSize: 14)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
