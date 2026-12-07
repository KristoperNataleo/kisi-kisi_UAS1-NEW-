// ============================================================
// produksusuuht.dart  -  CLASS ANAK: Inheritance saja
// ============================================================

// Import class induk.
import 'produk.dart';

// "extends Produk" = mewarisi id, nama, harga dari Produk.
// Perhatikan: TIDAK ada "with Diskon", jadi susu UHT tidak punya
// kemampuan diskon. Atribut khususnya hanya: rasa.
class Produksusuuht extends Produk {
  // Atribut khusus susu UHT. Private.
  String? _rasa;

  // Constructor. "super.xxx" meneruskan nilainya ke constructor Produk.
  // "rasa" milik class ini sendiri, jadi disimpan di bawah.
  Produksusuuht({super.id, super.nama, super.harga, rasa}) {
    _rasa = rasa;
  }

  // Getter dan setter untuk rasa.
  get getrasa => _rasa;
  set setrasa(rasa) => _rasa = rasa;
}
