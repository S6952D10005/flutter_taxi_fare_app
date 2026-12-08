import 'package:flutter_taxi_fare_app/utils/taxi_fare_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TaxiFareCalculator', () {
    test('กิโลเมตรแรก 35 บาท', () {
      expect(TaxiFareCalculator.distanceFare(0), 35);
      expect(TaxiFareCalculator.distanceFare(1), 35);
    });

    test('กิโลเมตรที่ 2–10 กิโลเมตรละ 6.50 บาท', () {
      expect(TaxiFareCalculator.distanceFare(2), 41.5);
      expect(TaxiFareCalculator.distanceFare(10), 93.5);
    });

    test('ข้ามหลายช่วงระยะทาง', () {
      // 35 + 9*6.5 + 10*7 + 5*8 = 203.5
      expect(TaxiFareCalculator.distanceFare(25), 203.5);
      // 35 + 58.5 + 70 + 160 + 170 + 180 + 20*10.5 = 883.5
      expect(TaxiFareCalculator.distanceFare(100), 883.5);
    });

    test('รวมค่ารถติด นาทีละ 3 บาท', () {
      expect(TaxiFareCalculator.trafficFare(7), 21);
      expect(TaxiFareCalculator.totalFare(25, 7), 224.5);
    });
  });
}
