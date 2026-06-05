class Part {
  final int? id;
  final String nama;
  final int harga;
  final int stok;
  final String? gambar;
  final String? deskripsi;

  Part({
    this.id,
    required this.nama,
    required this.harga,
    required this.stok,
    this.gambar,
    this.deskripsi,
  });

  factory Part.fromJson(Map<String, dynamic> json) {
    return Part(
      id: json['id'],
      nama: json['nama'] ?? '',
      harga: (json['harga'] as num?)?.toInt() ?? 0,
      stok: (json['stok'] as num?)?.toInt() ?? 0,
      gambar: json['gambar'] ?? json['gambarUrl'],
      deskripsi: json['deskripsi'] ?? '',
    );
  }

  String get hargaRupiah => "Rp $harga";
}
