import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter_libserialport/flutter_libserialport.dart';
import '../models/serial_settings.dart';

class WeighbridgeService {
  SerialPort? _port;
  final StreamController<double> _weightController =
      StreamController<double>.broadcast();
  bool _isConnected = false;

  bool get isConnected => _isConnected;

  final StreamController<String> _rawController =
      StreamController<String>.broadcast();
  Stream<double> get weightStream => _weightController.stream;
  Stream<String> get rawStream => _rawController.stream;

  List<String> getAvailablePorts() {
    return SerialPort.availablePorts;
  }

  Future<void> connect(SerialSettings settings) async {
    if (_isConnected) {
      await disconnect();
    }

    try {
      if (settings.portName.isEmpty) {
        throw Exception('No port selected');
      }

      final port = SerialPort(settings.portName);
      if (!port.openReadWrite()) {
        throw Exception('Could not open port ${settings.portName}');
      }

      _port = port;

      // Apply settings
      final config = port.config;
      config.baudRate = settings.baudRate;
      config.bits = settings.dataBits;
      config.stopBits = settings.stopBits;
      config.parity = settings.parity;
      // Note: mapping parity/flowControl might need specific enum conversion depending on library version,
      // keeping it simple for now as direct int assignment or default.

      // Setup handshake if needed (library specific implementation)
      // config.setFlowControl(settings.flowControl);

      port.config = config;

      _isConnected = true;

      // Start listening
      final reader = SerialPortReader(port);
      reader.stream.listen(
        (data) {
          _processData(data);
        },
        onError: (error) {
          disconnect();
        },
      );
    } catch (e) {
      _isConnected = false;
      rethrow;
    }
  }

  Future<void> disconnect() async {
    if (_port != null && _port!.isOpen) {
      _port!.close();
    }
    _port = null;
    _isConnected = false;
  }

  // Buffer to hold incoming fragments
  String _buffer = "";

  void _processData(Uint8List data) {
    try {
      // Decode bytes to string (ASCII usually)
      String incoming = utf8.decode(data, allowMalformed: true);
      _rawController.add(incoming); // Stream raw data for debug
      _buffer += incoming;

      // Split by newline to find complete messages
      // Standard weighbridges use CR LF (\r\n) or just CR (\r)
      while (_buffer.contains('\n') || _buffer.contains('\r')) {
        int index = _buffer.indexOf(RegExp(r'[\r\n]'));
        String message = _buffer.substring(0, index).trim();
        _buffer = _buffer.substring(index + 1);

        if (message.isNotEmpty) {
          double? weight = _parseWeight(message);
          if (weight != null) {
            _weightController.add(weight);
          }
        }
      }
    } catch (e) {
      // Handle parsing errors silently or log
    }
  }

  double? _parseWeight(String message) {
    // Regex to find the number in strings like "ST,GS,+  12340kg"
    // Looks for optional +/-, then digits, optionally with decimal
    final regExp = RegExp(r'([+-]?\d*\.?\d+)');
    final match = regExp.firstMatch(message);
    if (match != null) {
      return double.tryParse(match.group(0)!);
    }
    return null;
  }

  void dispose() {
    disconnect();
    _weightController.close();
  }
}
