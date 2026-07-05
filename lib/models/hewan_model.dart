class Hewan {
  final String id;
  final String? petugasId;
  final String namaHewan;
  final String jenisHewan;
  final String namaPemilik;
  final DateTime createdAt;

  Hewan({
    required this.id,
    this.petugasId,
    required this.namaHewan,
    required this.jenisHewan,
    required this.namaPemilik,
    required this.createdAt,
  });

  factory Hewan.fromJson(Map<String, dynamic> json) {
    return Hewan(
      id: json['id'] as String,
      petugasId: json['petugas_id'] as String?,
      namaHewan: json['nama_hewan'] as String,
      jenisHewan: json['jenis_hewan'] as String,
      namaPemilik: json['nama_pemilik'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'petugas_id': petugasId,
      'nama_hewan': namaHewan,
      'jenis_hewan': jenisHewan,
      'nama_pemilik': namaPemilik,
      'created_at': createdAt.toIso8601String(),
    };
  }
}