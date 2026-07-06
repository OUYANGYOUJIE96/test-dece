import 'dart:collection';

class ScaleFlowCalculator {
  final Duration windowDuration;
  final double deadband;
  final double maxFlow;
  final int smoothingSamples;

  final Queue<_WeightSample> _samples = Queue();
  final List<double> _flowBuffer = [];

  DateTime? _flowSettleUntil;
  bool _isSettling = false;

  ScaleFlowCalculator({
    this.windowDuration = const Duration(milliseconds: 800),
    this.deadband = 0.05,
    this.maxFlow = 8.0,
    this.smoothingSamples = 10,
  }) {
    if (smoothingSamples <= 0) {
      throw ArgumentError('smoothingSamples must be greater than 0');
    }
  }

  double addReading(DateTime timestamp, double weight) {
    _samples.addLast(_WeightSample(timestamp, weight));

    while (_samples.isNotEmpty &&
        timestamp.difference(_samples.first.timestamp) > windowDuration) {
      _samples.removeFirst();
    }

    if (_samples.length < 2) return 0.0;

    final first = _samples.first;
    final last = _samples.last;
    final deltaTimeMs =
        last.timestamp.difference(first.timestamp).inMilliseconds;
    final deltaWeight = last.weight - first.weight;

    if (deltaTimeMs <= 0 || deltaWeight.abs() < deadband) return 0.0;

    var flow = (deltaWeight * 1000) / deltaTimeMs;
    flow = flow.clamp(-maxFlow, maxFlow);

    _flowBuffer.add(flow);
    if (_flowBuffer.length > smoothingSamples) {
      _flowBuffer.removeAt(0);
    }

    if (_isSettling && _flowSettleUntil != null) {
      if (timestamp.isBefore(_flowSettleUntil!)) {
        return 0.0;
      }
      _isSettling = false;
      _flowSettleUntil = null;
    }

    return _flowBuffer.reduce((a, b) => a + b) / _flowBuffer.length;
  }

  void tare() {
    _samples.clear();
    _flowBuffer.clear();
    _isSettling = true;
    _flowSettleUntil = DateTime.now().add(windowDuration);
  }

  void reset() {
    _samples.clear();
    _flowBuffer.clear();
    _isSettling = false;
    _flowSettleUntil = null;
  }

  int get sampleCount => _samples.length;
}

class _WeightSample {
  final DateTime timestamp;
  final double weight;

  _WeightSample(this.timestamp, this.weight);
}