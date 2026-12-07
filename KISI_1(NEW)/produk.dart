// ============================================================
// produk.dart  -  CLASS INDUK (dasar) untuk semua produk
// ============================================================

// "abstract class" = class yang HANYA boleh jadi dasar/induk.
// Kita tidak boleh membuat objek langsung: Produk(...) akan error.
// Yang boleh dibuat adalah class turunannya (susu steril / susu UHT).
// Isinya data yang dimiliki SEMUA produk: id, nama, harga.
abstract class Produk {
  // Tanda "_" di depan nama = PRIVATE (hanya bisa diakses di file ini).
  // Dari file lain, datanya harus lewat getter/setter di bawah.
  // Tanda "?" artinya variabel boleh kosong (null).
  int? _id;
  String? _nama;
  double? _harga;

  // CONSTRUCTOR = fungsi khusus (namanya sama dengan class) yang
  // dipanggil saat objek dibuat. Kurung kurawal { } berarti parameter
  // dipanggil dengan NAMA, contoh: Produk(id: 1, nama: 'Susu').
  // (Parameter "berat" ada tetapi tidak dipakai di dalam.)
  Produk({id, nama, berat, harga}) {
    // Isi data private dengan nilai yang dikirim lewat constructor.
    _id = id;
    _nama = nama;
    _harga = harga;
  }

  // GETTER = "pintu baca": mengambil nilai dari data private.
  // Dipakai tanpa kurung, contoh: produk.getnama
  get getnama => _nama;
  get getid => _id;
  get getharga => _harga;

  // SETTER = "pintu ubah": mengganti nilai data private.
  // Dipakai dengan tanda sama dengan, contoh: produk.setnama = 'Baru'
  set setnama(nama) => _nama = nama;
  set setid(id) => _id = id;
  set setharga(harga) => _harga = harga;
}
