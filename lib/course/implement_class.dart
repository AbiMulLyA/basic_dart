// =================================
// 11. DEMO IMPLEMENTS (INTERFACE)
// =================================
import 'helper_class.dart';

void demoImplements(Function(String) updateOutput) {
  String result = "=== IMPLEMENTS (INTERFACE) ===\n\n";

  // 1) Interface sederhana
  Printer printer = ConsolePrinter();
  result += "Printer: ${printer.printDoc('Hello World')}\n";

  // 2) Multiple interfaces
  Bebek bebek = Bebek();
  result += "Bebek terbang: ${bebek.terbang()}\n";
  result += "Bebek renang: ${bebek.renang()}\n";

  // 3) Interface dengan properti (getter/setter)
  UserModel user = UserModel("A-007");
  result += "User awal: ${user.deskripsi()}\n";
  user.id = "B-123";
  result += "User diubah: ${user.deskripsi()}\n";

  // 4) Perbedaan extends vs implements pada abstract class yang sama
  //    - Sepeda IMPLEMENTS KendaraanImpl -> wajib mendefinisikan ulang semua member
  //    - MobilImpl EXTENDS KendaraanImpl -> bisa pakai field 'merk' dari superclass
  Sepeda sepeda = Sepeda("Polygon");
  result += "Sepeda start: ${sepeda.getStart()}\n";

  // Additional examples - Comment/Uncomment for demo
  // Drone drone = Drone("DJI");
  // result += "Drone: ${drone.terbang()}\n";

  updateOutput(result);
}
