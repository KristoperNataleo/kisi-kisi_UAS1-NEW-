// ============================================================
// produksususteril.dart  -  CLASS ANAK: Inheritance + Mixin
// ============================================================

// Import file yang dibutuhkan: mixin Diskon dan class induk Produk.
import 'diskon.dart';
import 'produk.dart';

// Cara membaca baris di bawah:
//   "extends Produk" = INHERITANCE (pewarisan): class ini mewarisi
//        id, nama, harga beserta getter/setter-nya dari Produk.
//   "with Diskon"    = MIXIN: class ini juga mendapat kemampuan diskon
//        (hargaDiskon, gethargadiskon, sethargadiskon).
// Jadi Produksususteril punya: id, nama, harga, diskon, dan kemasan.
class Produksususteril extends Produk with Diskon {
  // Atribut khusus susu steril (tidak dimiliki susu UHT). Private.
  String? _kemasan;

  // Constructor. "super.id, super.nama, super.harga" artinya nilai itu
  // langsung diteruskan ke constructor class induk (Produk).
  // "kemasan" tidak punya super karena milik class ini sendiri.
  Produksususteril({super.id, super.nama, super.harga, kemasan}) {
    // Simpan nilai kemasan ke atribut private.
    _kemasan = kemasan;
  }

  // Getter dan setter khusus untuk kemasan.
  get getkemasan => _kemasan;
  set setkemasan(kemasan) => _kemasan = kemasan;
}
