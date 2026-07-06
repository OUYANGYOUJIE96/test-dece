import 'package:flutter_test/flutter_test.dart';
import 'package:reaprime/src/models/device/impl/weighmaster/weighmaster_scale.dart';

void main() {
  group('WeighMasterScale', () {
    test('parseFrame decodes positive weight', () {
      final snapshot = WeighMasterScale.parseFrame([
        0x01,
        0x02,
        0x01,
        0x00,
        0x00,
        0x30,
        0x39,
      ]);

      expect(snapshot, isNotNull);
      expect(snapshot!.weight, closeTo(1234.5, 0.001));
      expect(snapshot.batteryLevel, 0);
    });

    test('parseFrame decodes negative weight', () {
      final snapshot = WeighMasterScale.parseFrame([
        0x01,
        0x02,
        0x01,
        0x01,
        0x00,
        0x00,
        0x7B,
      ]);

      expect(snapshot, isNotNull);
      expect(snapshot!.weight, closeTo(-12.3, 0.001));
    });

    test('parseFrame returns null for short frames', () {
      expect(WeighMasterScale.parseFrame([0x01, 0x02]), isNull);
    });
  });
}
