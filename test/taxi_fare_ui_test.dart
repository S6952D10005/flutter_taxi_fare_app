import 'package:flutter_taxi_fare_app/views/taxi_fare_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  // ใน test ไม่มีอินเทอร์เน็ต จึงปิดการโหลดฟอนต์ (จะใช้ฟอนต์เริ่มต้นแทน)
  GoogleFonts.config.allowRuntimeFetching = false;

  Future<void> pumpPage(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: TaxiFareUi()));
  }

  testWidgets('ไม่กรอกอะไรเลย แสดง Error ใต้ทั้งสองช่อง', (tester) async {
    await pumpPage(tester);
    await tester.tap(find.text('คำนวณค่าโดยสาร'));
    await tester.pump();

    expect(find.text('กรุณากรอกระยะทาง'), findsWidgets);
    expect(find.text('กรุณากรอกเวลารถติด (ถ้าไม่ติดให้ใส่ 0)'), findsOneWidget);
    expect(find.text('0.00'), findsOneWidget);
  });

  testWidgets('กรอกครบ คำนวณได้ และ Error หายเมื่อพิมพ์', (tester) async {
    await pumpPage(tester);
    final fields = find.byType(TextField);

    await tester.tap(find.text('คำนวณค่าโดยสาร'));
    await tester.pump();
    await tester.enterText(fields.at(0), '25');
    await tester.pump();
    expect(find.text('กรุณากรอกเวลารถติด (ถ้าไม่ติดให้ใส่ 0)'), findsOneWidget);

    await tester.enterText(fields.at(1), '7');
    await tester.pump();
    expect(find.text('กรุณากรอกเวลารถติด (ถ้าไม่ติดให้ใส่ 0)'), findsNothing);

    await tester.tap(find.text('คำนวณค่าโดยสาร'));
    await tester.pump();
    expect(find.text('224.50'), findsOneWidget);
  });
}
