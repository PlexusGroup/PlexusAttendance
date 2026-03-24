class DigitalId {
  final String name;
  final String nrc;
  final String portrait;
  final String qrCode;

  DigitalId({
    required this.name,
    required this.nrc,
    required this.portrait,
    required this.qrCode,
  });

  factory DigitalId.fromJson(Map<String, dynamic> json) => DigitalId(
        name: json['name'] as String,
        nrc: json['nrc'] as String,
        portrait: json['portrait'] as String,
        qrCode: json['qrCode'] as String,
      );
}
