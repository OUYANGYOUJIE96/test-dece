import 'scale_flow_calculator.dart';

void main() {
  final calculator = ScaleFlowCalculator(
    windowDuration: Duration(milliseconds: 800),
    deadband: 0.05,
    maxFlow: 8.0,
    smoothingSamples: 10,
  );

  final now = DateTime.now();

  double flow1 = calculator.addReading(now, 0.0);
  print('Time 0s, Weight 0g, Flow: ${flow1.toStringAsFixed(2)} g/s');

  double flow2 = calculator.addReading(now.add(Duration(milliseconds: 100)), 0.0);
  print('Time 0.1s, Weight 0g, Flow: ${flow2.toStringAsFixed(2)} g/s');

  double flow3 = calculator.addReading(now.add(Duration(milliseconds: 200)), 0.5);
  print('Time 0.2s, Weight 0.5g, Flow: ${flow3.toStringAsFixed(2)} g/s');

  double flow4 = calculator.addReading(now.add(Duration(milliseconds: 400)), 2.0);
  print('Time 0.4s, Weight 2.0g, Flow: ${flow4.toStringAsFixed(2)} g/s');

  double flow5 = calculator.addReading(now.add(Duration(milliseconds: 600)), 3.5);
  print('Time 0.6s, Weight 3.5g, Flow: ${flow5.toStringAsFixed(2)} g/s');

  double flow6 = calculator.addReading(now.add(Duration(milliseconds: 800)), 5.0);
  print('Time 0.8s, Weight 5.0g, Flow: ${flow6.toStringAsFixed(2)} g/s');

  calculator.tare();

  double flowAfterTare = calculator.addReading(now.add(Duration(milliseconds: 900)), 0.0);
  print('After tare, Flow: ${flowAfterTare.toStringAsFixed(2)} g/s');
}

abstract class BluetoothScale {
  Stream<double> get weightStream;
  Future<void> tare();
}

class ScaleFlowIntegration {
  final BluetoothScale scale;
  final ScaleFlowCalculator _calculator;

  ScaleFlowIntegration({
    required this.scale,
    ScaleFlowCalculator? calculator,
  }) : _calculator = calculator ?? ScaleFlowCalculator();

  void startListening() {
    scale.weightStream.listen((weight) {
      final flow = _calculator.addReading(DateTime.now(), weight);
      onFlowUpdate(flow, weight);
    });
  }

  void onFlowUpdate(double flow, double weight) {
    print('Weight: ${weight.toStringAsFixed(2)}g, Flow: ${flow.toStringAsFixed(2)}g/s');
  }

  Future<void> tare() async {
    _calculator.tare();
    await scale.tare();
  }
}