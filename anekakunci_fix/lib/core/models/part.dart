import '../../core/utils/currency_format.dart';

class Part {
  final int id;
  final String nama;
  final int harga;
  final int stok;
  final String? gambar;
  final String? deskripsi;

  Part({
    required this.id,
    required this.nama,
    required this.harga,
    required this.stok,
    this.gambar,
    this.deskripsi,
  });

  factory Part.fromJson(Map<String, dynamic> json) {
    return Part(
      id: json['id'] ?? 0,
      nama: json['nama'] ?? '',
      harga: (json['harga'] as num?)?.toInt() ?? 0,
      stok: (json['stok'] as num?)?.toInt() ?? 0,
      gambar: json['gambar'],
      deskripsi: json['deskripsi'],
    );
  }

  String get hargaRupiah => CurrencyFormat.rupiah(harga);
}
