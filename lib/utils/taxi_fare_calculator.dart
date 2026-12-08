/// คำนวณค่าโดยสารแท็กซี่มิเตอร์
///
/// อัตราค่าโดยสาร
/// - กิโลเมตรแรก: 35 บาท
/// - กิโลเมตรที่ 2–10: กิโลเมตรละ 6.50 บาท
/// - กิโลเมตรที่ 10–20: กิโลเมตรละ 7.00 บาท
/// - กิโลเมตรที่ 20–40: กิโลเมตรละ 8.00 บาท
/// - กิโลเมตรที่ 40–60: กิโลเมตรละ 8.50 บาท
/// - กิโลเมตรที่ 60–80: กิโลเมตรละ 9.00 บาท
/// - ระยะทางเกิน 80 กม. ขึ้นไป: กิโลเมตรละ 10.50 บาท
/// - กรณีรถติด: นาทีละ 3.00 บาท
class TaxiFareCalculator {
  static const double firstKmFare = 35.0;
  static const double trafficRatePerMinute = 3.0;

  /// ช่วงระยะทาง [เริ่ม, สิ้นสุด) และอัตราต่อกิโลเมตร
  static const List<({double from, double to, double rate})> distanceRates = [
    (from: 1, to: 10, rate: 6.50),
    (from: 10, to: 20, rate: 7.00),
    (from: 20, to: 40, rate: 8.00),
    (from: 40, to: 60, rate: 8.50),
    (from: 60, to: 80, rate: 9.00),
    (from: 80, to: double.infinity, rate: 10.50),
  ];

  /// ค่าโดยสารตามระยะทาง (ไม่รวมค่ารถติด)
  static double distanceFare(double km) {
    double fare = firstKmFare;
    for (final r in distanceRates) {
      if (km <= r.from) break;
      final double kmInRange = (km < r.to ? km : r.to) - r.from;
      fare += kmInRange * r.rate;
    }
    return fare;
  }

  /// ค่ารถติด
  static double trafficFare(double minutes) => minutes * trafficRatePerMinute;

  /// ค่าโดยสารทั้งหมด = ค่าระยะทาง + ค่ารถติด
  static double totalFare(double km, double trafficMinutes) =>
      distanceFare(km) + trafficFare(trafficMinutes);
}
