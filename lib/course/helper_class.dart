// =================================
// HELPER CLASSES
// =================================

class Mahasiswa {
  String nama;
  int umur;
  String jurusan;

  Mahasiswa(this.nama, this.umur, this.jurusan);

  String getStatus() {
    return umur >= 18 ? 'Dewasa' : 'Remaja';
  }

  String getInfoString() {
    return 'Nama: $nama, Umur: $umur, Jurusan: $jurusan';
  }
}

class Mobil {
  String merk;
  int tahun;

  Mobil(this.merk, this.tahun);
  Mobil.baru(this.merk) : tahun = 2024;
}

class Hewan {
  String nama;
  int umur;

  Hewan(this.nama, this.umur);
}

class Kucing extends Hewan {
  String ras;

  Kucing(super.nama, super.umur, this.ras);

  String getInfo() {
    return 'Nama: $nama, Umur: $umur tahun, Ras: $ras';
  }

  String getBersuara() {
    return '$nama mengeong: Meow!';
  }

  String getBermain() {
    return '$nama sedang bermain dengan bola';
  }
}

abstract class KendaraanImpl {
  String merk;
  KendaraanImpl(this.merk);

  void start();
  void stop();
  String getStart();
}

class Motor extends KendaraanImpl {
  Motor(super.merk);

  @override
  void start() {}

  @override
  void stop() {}

  @override
  String getStart() {
    return '$merk motor dinyalakan dengan kick starter';
  }
}

class MobilImpl extends KendaraanImpl {
  MobilImpl(super.merk);

  @override
  void start() {}

  @override
  void stop() {}

  @override
  String getStart() {
    return '$merk mobil dinyalakan dengan tombol';
  }
}


// =================================
// INTERFACES UNTUK DEMO IMPLEMENTS
// =================================

// 1) Interface sederhana
abstract class Printer {
  String printDoc(String text);
}

class ConsolePrinter implements Printer {
  @override
  String printDoc(String text) => "Mencetak: $text";
}

// 2) Multiple interfaces
abstract class Terbang {
  String terbang();
}

abstract class Renang {
  String renang();
}

class Bebek implements Terbang, Renang {
  @override
  String terbang() => "Kepakan sayap pendek, melayang rendah";

  @override
  String renang() => "Mengayuh dengan kaki berselaput";
}

// 3) Interface dengan properti (getter/setter)
abstract class Identitas {
  String get id;
  set id(String value);

  String deskripsi();
}

class UserModel implements Identitas {
  @override
  String id;

  UserModel(this.id);

  @override
  String deskripsi() => "User#$id";
}

// 4) Perbedaan EXTENDS vs IMPLEMENTS pada abstract class yang ada
//    Catatan: IMPLEMENTS mewajibkan mendeklarasikan ulang SEMUA member,
//    termasuk field/properti yang ada di interface.
class Sepeda implements KendaraanImpl {
  @override
  String merk;

  Sepeda(this.merk);

  @override
  void start() {
    // simulasi start
  }

  @override
  void stop() {
    // simulasi stop
  }

  @override
  String getStart() => "$merk sepeda mulai bergerak saat dikayuh";
}

// (Optional) Contoh lain multiple interfaces + properti tambahan
class Drone implements Terbang {
  final String model;
  Drone(this.model);

  @override
  String terbang() => "Drone $model tinggal landas secara vertikal";
}
