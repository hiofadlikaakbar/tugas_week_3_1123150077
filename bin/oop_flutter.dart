class Mahasiswa {
  String nama;
  String nim;
  String jurusan;
  int angkatan;

  Mahasiswa({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.angkatan,
  });
  void tampilkanData() {
    print("Nama : $nama");
    print("NIM : $nim");
    print("Jurusan : $jurusan");
    print("Angkatan : $angkatan");
  }
}

class AsistenDosen extends Mahasiswa {
  String mataKuliah;

  AsistenDosen({
    required String nama,
    required String nim,
    required String jurusan,
    required int angkatan,
    required this.mataKuliah,
  }) : super(nama: nama, nim: nim, jurusan: jurusan, angkatan: angkatan);

  // Override method
  @override
  void tampilkanData() {
    super.tampilkanData();
    print("Asisten MK: $mataKuliah");
  }
}

abstract class Pendaftaran {
  void daftarMatkul(String matkul);
}

class MahasiswaAktif extends Mahasiswa implements Pendaftaran {
  List<String> matkulDiambil = [];

  MahasiswaAktif({
    required String nama,
    required String nim,
    required String jurusan,
    required int angkatan,
  }) : super(nama: nama, nim: nim, jurusan: jurusan, angkatan: angkatan);

  @override
  void daftarMatkul(String matkul) {
    matkulDiambil.add(matkul);
    print("$nama berhasil daftar mata kuliah $matkul");
  }
}

void main() {
  var mhs1 = Mahasiswa(
    nama: "Budi Santoso",
    nim: "123456",
    jurusan: "Informatika",
    angkatan: 2022,
  );
  mhs1.tampilkanData();

  print("----------");

  var asdos = AsistenDosen(
    nama: "Siti Aminah",
    nim: "654321",
    jurusan: "Sistem Informasi",
    angkatan: 2021,
    mataKuliah: "Pemrograman Mobile",
  );
  asdos.tampilkanData();

  print("----------");

  var mhs2 = MahasiswaAktif(
    nama: "Andi Wijaya",
    nim: "112233",
    jurusan: "Teknik Elektro",
    angkatan: 2023,
  );

  mhs2.daftarMatkul("Algoritma");
  mhs2.daftarMatkul("Basis Data");
  mhs2.tampilkanData();
  print("Matkul yang diambil: ${mhs2.matkulDiambil}");

  var mhs3 = MahasiswaAktif(
    nama: "Windah Basudara",
    nim: "112255",
    jurusan: "Teknik Informatika",
    angkatan: 2023,
  );
  mhs3.daftarMatkul("Pemrograman Berbasis Web");
  mhs3.daftarMatkul("Pemrograman Berbasis Mobile");
  mhs3.tampilkanData();
  print("Matkul yang diambil: ${mhs3.matkulDiambil}");
}
