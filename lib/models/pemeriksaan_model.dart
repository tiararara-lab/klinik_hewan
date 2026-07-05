class Pemeriksaan {
  final String id;
  final String? petugasId;
  final String hewanId;
  final String diagnosa;
  final int biaya;
  final DateTime createdAt;

  Pemeriksaan({
    required this.id,
    this.petugasId,
    required this.hewanId,
    required this.diagnosa,
    required this.biaya,
    required this.createdAt,
  });

  factory Pemeriksaan.fromJson(Map<String, dynamic> json) {
    return Pemeriksaan(
      id: json['id'] as String,
      petugasId: json['petugas_id'] as String?,
      hewanId: json['hewan_id'] as String,
      diagnosa: json['diagnosa'] as String,
      biaya: json['biaya'] as int,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'petugas_id': petugasId,
      'hewan_id': hewanId,
      'diagnosa': diagnosa,
      'biaya': biaya,
      'created_at': createdAt.toIso8601String(),
    };
  }
}