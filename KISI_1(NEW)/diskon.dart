// ============================================================
// diskon.dart  -  MIXIN (paket kemampuan tambahan)
// ============================================================

// "mixin" = kumpulan data + fungsi yang bisa "ditempelkan" ke class
// mana pun memakai kata "with", tanpa harus jadi induknya.
// Di sini kemampuan yang dibagikan adalah: DISKON.
// Mixin ini ditempel ke Produksususteril (lihat produksususteril.dart).
mixin Diskon {
  // Menyimpan harga setelah diskon. Nilai awalnya 0 = belum ada diskon.
  // (Itu sebabnya di main.dart dicek "> 0" untuk tahu ada diskon atau tidak.)
  double? _hargadiskon = 0;

  // METHOD untuk MENGHITUNG harga setelah diskon.
  // Rumus: harga - (harga x persen / 100)
  // Contoh: harga 10000, persen 20 -> 10000 - 2000 = 8000
  // PENTING: method ini hanya menghitung dan mengembalikan hasil (return),
  // belum menyimpannya. Untuk menyimpan, pakai setter di bawah.
  double hargaDiskon(int persen, double harga) {
    var hargadiskon = harga - (harga * persen / 100);
    return hargadiskon;
  }

  // GETTER: membaca harga diskon yang tersimpan.
  get gethargadiskon => _hargadiskon;

  // SETTER: menyimpan harga diskon ke objek.
  // Contoh pemakaian: susu.sethargadiskon = susu.hargaDiskon(20, 10000);
  set sethargadiskon(hargadiskon) => _hargadiskon = hargadiskon;
}
