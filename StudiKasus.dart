import 'dart:io';

// ====== ENKAPSULASI ======
class Hutan {
  final List<int> _tinggiPohon;

  Hutan(this._tinggiPohon);

  // Getter agar data pohon tidak bisa diakses langsung
  List<int> get tinggi => _tinggiPohon;

  // Hitung total kayu yang bisa diperoleh jika batas tinggi X ditetapkan
  int potongKayu(int batas) {
    int total = 0;
    for (var t in _tinggiPohon) {
      if (t > batas) total += (t - batas);
    }
    return total;
  }
}

// ====== PEWARISAN ======
class Tebang extends Hutan {
  Tebang(List<int> tinggi) : super(tinggi);

  // ====== POLIMORFISME ======
  // Override metode potongKayu dengan tambahan logging
  @override
  int potongKayu(int batas) {
    int total = super.potongKayu(batas);
    print("Batas $batas menghasilkan total kayu: $total");
    return total;
  }
}

// ====== KOMPOSISI ======
class ProyekTebang {
  final Tebang tebang; // komposisi: proyek memiliki Tebang

  ProyekTebang(this.tebang);

  int cariBatasOptimal(int kebutuhanKayu) {
    int kiri = 0;
    int kanan = tebang.tinggi.reduce((a, b) => a > b ? a : b);
    int hasil = -1;

    while (kiri <= kanan) {
      int tengah = (kiri + kanan) ~/ 2;
      int total = tebang.potongKayu(tengah);

      if (total >= kebutuhanKayu) {
        hasil = tengah; // masih cukup → coba batas lebih tinggi
        kiri = tengah + 1;
      } else {
        kanan = tengah - 1;
      }
    }
    return hasil;
  }
}

// ====== PROGRAM UTAMA ======
void main() {
  print("Masukkan N dan M:");
  var input1 = stdin.readLineSync()!.split(' ').map(int.parse).toList();
  int n = input1[0];
  int m = input1[1];

  print("Masukkan tinggi pohon:");
  var tinggi = stdin.readLineSync()!.split(' ').map(int.parse).toList();

  var proyek = ProyekTebang(Tebang(tinggi));

  int batas = proyek.cariBatasOptimal(m);

  print("Batas ketinggian maksimum optimal: $batas");
}
