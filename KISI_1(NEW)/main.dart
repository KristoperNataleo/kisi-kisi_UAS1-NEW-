// ============================================================
// UAS OOP - Supermarket Apa Adanya
// File: main.dart  -  program utama (menggabungkan semua class)
//
// Konsep materi yang dipakai di file ini:
// 1. Abstract class   -> Produk (tidak bisa dibuat objek langsung)
// 2. Inheritance      -> Produksususteril & Produksusuuht "extends" Produk
// 3. Mixin            -> Produksususteril "with" Diskon
// 4. Constructor      -> named parameters {id:, nama:, harga:, ...}
// 5. Getter & Setter  -> getnama, getharga, sethargadiskon, dst.
// 6. Polymorphism     -> List<Produk> menyimpan 2 jenis produk berbeda
// ============================================================

// "dart:io" = library bawaan Dart untuk input/output konsol:
// stdin (membaca ketikan user) dan stdout (menulis ke layar).
import 'dart:io';
// Import file class buatan sendiri (harus satu folder dengan main.dart).
// diskon.dart tidak perlu diimport di sini karena sudah diimport
// oleh produksususteril.dart dan kemampuannya ikut menempel di class itu.
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

// List bertipe induk (Produk) bisa diisi objek anak = polymorphism
// ("satu tipe, banyak bentuk"): Susu Steril dan Susu UHT disimpan
// bersama dalam satu list karena keduanya turunan Produk.
// Variabel global: ditulis di luar fungsi agar bisa dipakai semua fungsi.
List<Produk> katalog = [];

// Penghitung ID otomatis
// Dipakai sebagai id produk baru, lalu dinaikkan 1 setiap ada produk
// yang berhasil ditambahkan. Mulai dari 1.
int nomor = 1;

// main() = titik awal program. Isinya hanya perulangan menu.
void main() {
  // while (true) = diulang terus tanpa henti, jadi menu selalu muncul
  // kembali setelah satu aksi selesai. (Hentikan dengan Ctrl+C.)
  while (true) {
    tampilmenu();
    // stdout.write = cetak TANPA pindah baris (beda dengan print).
    stdout.write('Pilih Menu (1/2/3): ');
    // readLineSync() membaca satu baris ketikan user.
    // Hasilnya String? (boleh null), jadi variabelnya juga String?.
    String? pilihan = stdin.readLineSync();

    // switch-case: cocokkan isi 'pilihan' dengan tiap case.
    // "break" wajib supaya tidak lanjut ke case berikutnya.
    switch (pilihan) {
      case '1':
        tambahproduk();
        break;
      case '2':
        lihatproduk();
        break;
      case '3':
        hapusproduk();
        break;
      default:
        // Dijalankan jika tidak ada case yang cocok.
        print('Pilihan tidak valid');
    }
  }
}

// Hanya mencetak menu. Dipisah jadi fungsi sendiri agar main() rapi.
void tampilmenu() {
  // '\n' = pindah baris, jadi ada baris kosong sebelum judul.
  print('\n--Supermarket Apa Adanya--');
  print('1. Tambah Produk');
  print('2. Lihat Produk');
  print('3. Hapus Produk');
}

// MENU 1: menambah produk (Susu Steril atau Susu UHT).
void tambahproduk() {
  print('\n-- Tambah Produk --');
  print('1. Produk Susu Steril');
  print('2. Produk Susu UHT');
  stdout.write('Pilih Produk (1/2): ');
  String? jenis = stdin.readLineSync();

  if (jenis == '1') {
    // ----- Susu Steril -----
    stdout.write('Nama Produk Susu Steril : ');
    // "?? ''" artinya: jika hasilnya null, pakai teks kosong.
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Harga Produk Susu Steril : ');
    // Ketikan selalu berupa teks, jadi diubah ke angka dengan tryParse.
    // Jika gagal (mis. user mengetik huruf) hasilnya null, lalu
    // "?? 0" memberi nilai cadangan 0 agar program tidak crash.
    double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0;

    stdout.write('Kemasan Produk Susu Steril (1. Kaca / 2. Kaleng): ');
    String? pilihKemasan = stdin.readLineSync();
    // Ubah angka pilihan menjadi teks. Selain 1 dan 2 tetap '' (kosong).
    String kemasan = '';
    if (pilihKemasan == '1') {
      kemasan = 'Kaca';
    } else if (pilihKemasan == '2') {
      kemasan = 'Kaleng';
    }

    stdout.write('Apakah ada Diskon (ya/tidak) : ');
    String? adaDiskon = stdin.readLineSync();
    // 0 = tidak ada diskon. Hanya diisi jika user menjawab 'ya'.
    int persen = 0;
    if (adaDiskon == 'ya') {
      stdout.write('Berapa persen diskon ? (tanpa %): ');
      // Persen berupa bilangan bulat, jadi pakai int.tryParse.
      persen = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    }

    // Membuat OBJEK dari class Produksususteril lewat constructor.
    // Parameter bernama (id:, nama:, ...) sehingga urutannya bebas.
    // id diisi 'nomor' supaya otomatis berbeda untuk tiap produk.
    Produksususteril susu = Produksususteril(
      id: nomor,
      nama: nama,
      harga: harga,
      kemasan: kemasan,
    );

    // hargaDiskon() dari mixin Diskon, hasilnya disimpan lewat setter
    // Langkahnya: (1) hargaDiskon() MENGHITUNG harga setelah diskon,
    // (2) sethargadiskon = ... MENYIMPAN hasilnya ke objek susu.
    // Hanya dijalankan jika ada diskon (persen > 0).
    if (persen > 0) {
      susu.sethargadiskon = susu.hargaDiskon(persen, harga);
    }

    // Masukkan objek ke list. Boleh, karena Produksususteril
    // adalah turunan Produk (tipe list-nya).
    katalog.add(susu);
  } else if (jenis == '2') {
    // ----- Susu UHT -----
    stdout.write('Nama Produk Susu UHT : ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Harga Produk Susu UHT : ');
    double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0;

    stdout.write('Rasa Produk Susu UHT: ');
    String rasa = stdin.readLineSync() ?? '';

    // Susu UHT tidak punya diskon, jadi langsung dibuat dan dimasukkan.
    Produksusuuht uht = Produksusuuht(
      id: nomor,
      nama: nama,
      harga: harga,
      rasa: rasa,
    );

    katalog.add(uht);
  } else {
    // Pilihan jenis tidak valid: beri pesan lalu KELUAR dari fungsi
    // dengan return, sehingga nomor++ dan pesan sukses di bawah
    // tidak dijalankan.
    print('Pilihan tidak valid');
    return;
  }

  // Dua baris ini ada di luar if/else, jadi berlaku untuk kedua jenis
  // produk. nomor++ sama dengan nomor = nomor + 1, supaya produk
  // berikutnya mendapat id yang berbeda.
  nomor++;
  print('Produk berhasil ditambahkan');
}

// MENU 2: menampilkan semua produk di katalog.
void lihatproduk() {
  print('\n-- Lihat Produk --');

  // Validasi: jika list kosong, beri pesan lalu hentikan fungsi.
  if (katalog.isEmpty) {
    print('Katalog masih kosong');
    return;
  }

  // for: i = posisi di list (mulai 0), berhenti sebelum sampai length.
  for (int i = 0; i < katalog.length; i++) {
    var element = katalog[i];
    // Nomor tampilan dimulai dari 1, sedangkan indeks list dari 0.
    int no = i + 1;

    // Operator "is" mengecek tipe ASLI objek di dalam List<Produk>
    // Perlu dicek karena atribut tiap jenis berbeda (kemasan/diskon
    // vs rasa). Setelah lolos "is", Dart otomatis menganggap element
    // sebagai tipe itu, jadi getkemasan / getrasa bisa dipakai.
    if (element is Produksususteril) {
      // Operator ternary: kondisi ? nilaiJikaBenar : nilaiJikaSalah
      // Jika harga diskon > 0 tampilkan angkanya, selain itu teks pengganti.
      var diskon = element.gethargadiskon > 0
          ? element.gethargadiskon
          : 'Tidak ada Diskon';
      // $variabel menyisipkan nilai ke dalam teks; ${...} dipakai untuk
      // ekspresi seperti pemanggilan getter.
      print('$no. id : ${element.getid} | ${element.getnama} | '
          '${element.getharga} | ${element.getkemasan} | $diskon');
    } else if (element is Produksusuuht) {
      print('$no. id : ${element.getid} | ${element.getnama} | '
          '${element.getharga} | ${element.getrasa}');
    }
  }
}

// MENU 3: menghapus produk berdasarkan id.
void hapusproduk() {
  // Tampilkan daftar dulu supaya user bisa melihat ID
  lihatproduk();

  // Hapus hanya berjalan jika katalog tidak kosong
  // ("return;" langsung keluar dari fungsi).
  if (katalog.isEmpty) return;

  stdout.write('Pilih id produk yang mau dihapus (1/2/3...) : ');
  // int? karena tryParse bisa menghasilkan null jika input bukan angka.
  int? id = int.tryParse(stdin.readLineSync() ?? '');

  // Cari berdasarkan getid
  // index -1 = tanda "belum ketemu". Yang dibandingkan adalah ID produk,
  // BUKAN nomor urut tampilan, karena setelah ada yang dihapus keduanya
  // bisa tidak sama lagi.
  int index = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == id) {
      index = i;
      // break = hentikan perulangan karena sudah ketemu.
      break;
    }
  }

  // Masih -1 berarti sampai habis tidak ada ID yang cocok.
  if (index == -1) {
    print('Produk tidak ada dalam list');
    return;
  }

  // Konfirmasi dulu dengan menyebut nama produk yang akan dihapus.
  stdout.write('Apakah Anda yakin hapus produk ${katalog[index].getnama}? (ya/tidak): ');
  String? konfirmasi = stdin.readLineSync();

  if (konfirmasi == 'ya') {
    // removeAt(index) menghapus elemen pada posisi tersebut.
    katalog.removeAt(index);
    print('Produk berhasil dihapus');
  } else {
    // Jawaban apa pun selain 'ya' dianggap batal.
    print('Produk tidak jadi dihapus');
  }
}
