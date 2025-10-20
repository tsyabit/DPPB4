class Kendaraan {
  void jalan() {
    print("Kendaraan sedang berjalan");
  }
}

class Mobil extends Kendaraan {
  void klakson() {
    print("Mobil membunyikan klakson: Tin tin!");
  }
}

class Pesawat extends Kendaraan {
  @override
  void jalan() {
    print("Pesawat bergerak di landasan pacu");
  }

  void terbang() {
    print("Pesawat lepas landas dan terbang di udara");
  }
}

void main() {
  var mobil = Mobil();
  mobil.jalan();
  mobil.klakson();

  var pesawat = Pesawat();
  pesawat.jalan();
  pesawat.terbang();
}
