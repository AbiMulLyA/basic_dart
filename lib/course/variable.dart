// =================================
// 1. DEMO VARIABLES & DATA TYPES
// =================================

void demoVariables(Function(String) updateOutput) {
  String result = "=== VARIABLES & DATA TYPES ===\n\n";

  // Basic examples - Always shown
  // String nama = 'Ahmad';
  // int umur = 25;
  // result += "String nama = \"Ahmad\" → $nama\n";
  // result += "int umur = 25 → $umur\n";

  // Additional examples - Comment/Uncomment for demo
  // double tinggi = 175;
  // result += "double tinggi = 175.5 → $tinggi cm\n";

  // bool isStudent = false;
  // result += "bool isStudent = true → $isStudent\n";

  // dynamic nilai = true;
  // result += "dynamic nilai = \"Bisa apa saja\" → $nilai\n";
  // nilai = 100;
  // result += "nilai =  $nilai (dynamic bisa berubah)\n";
  // result += "Tipe nilai adalah ${nilai.runtimeType}\n\n";

  // var kota = 99;
  // result += "var kota = \"Jakarta\" → $kota\n";

  const pi = 'string';
  final waktuSekarang = DateTime.now();

  // pi = 3.20;
  // waktuSekarang = DateTime(2020);

  result += "const pi = 3.14159 → $pi\n";
  result += "final waktu = DateTime.now() → $waktuSekarang\n";

  updateOutput(result);
}
