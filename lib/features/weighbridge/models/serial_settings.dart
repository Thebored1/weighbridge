class SerialSettings {
  String portName;
  int baudRate;
  int dataBits;
  int parity; // 0: None, 1: Odd, 2: Even
  int stopBits; // 1 or 2
  int flowControl; // 0: None, 1: RTS/CTS, 2: XON/XOFF, 3: DTR/DSR

  SerialSettings({
    this.portName = '',
    this.baudRate = 9600,
    this.dataBits = 8,
    this.parity = 0,
    this.stopBits = 1,
    this.flowControl = 0,
  });

  Map<String, dynamic> toJson() => {
    'portName': portName,
    'baudRate': baudRate,
    'dataBits': dataBits,
    'parity': parity,
    'stopBits': stopBits,
    'flowControl': flowControl,
  };

  factory SerialSettings.fromJson(Map<String, dynamic> json) => SerialSettings(
    portName: json['portName'] ?? '',
    baudRate: json['baudRate'] ?? 9600,
    dataBits: json['dataBits'] ?? 8,
    parity: json['parity'] ?? 0,
    stopBits: json['stopBits'] ?? 1,
    flowControl: json['flowControl'] ?? 0,
  );
}
