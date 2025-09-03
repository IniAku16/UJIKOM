import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'student_controller.dart';

class UpdateController extends GetxController {
  final namaC = TextEditingController();
  final nikC = TextEditingController();
  final kkC = TextEditingController();
  final tempatLahirC = TextEditingController();
  final tanggalLahirC = TextEditingController();
  final pendidikanC = TextEditingController();
  final sekolahC = TextEditingController();
  final kejuruanC = TextEditingController();
  final hpC = TextEditingController();
  final emailC = TextEditingController();
  final aktivitasC = TextEditingController();
  final id_majoreC = RxnString();
  final jenis_kelaminC = RxnString();
  final statusC = RxnString();

  late int studentId;

  void setData(Map<String, dynamic> student) {
    studentId = student["id"];
    id_majoreC.value = student["id_majore"]?.toString();
    jenis_kelaminC.value = student["jenis_kelamin"];
    statusC.value = student["status"];
    namaC.text = student["nama_lengkap"] ?? "";
    nikC.text = student["nik"] ?? "";
    kkC.text = student["kartu_keluarga"] ?? "";
    tempatLahirC.text = student["tempat_lahir"] ?? "";
    tanggalLahirC.text = student["tanggal_lahir"] ?? "";
    pendidikanC.text = student["pendidikan_terakhir"] ?? "";
    sekolahC.text = student["nama_sekolah"] ?? "";
    kejuruanC.text = student["kejuruan"] ?? "";
    hpC.text = student["nomor_hp"] ?? "";
    emailC.text = student["email"] ?? "";
    aktivitasC.text = student["aktivitas_saat_ini"] ?? "";
  }

  Future<void> updateData() async {
final studentC = Get.find<StudentController>();

    final data = {
      "id_majore": int.parse(id_majoreC.value ?? "1"),
      "jenis_kelamin": jenis_kelaminC.value ?? "Laki-laki",
      "nama_lengkap": namaC.text.trim(),
      "nik": nikC.text.trim(),
      "kartu_keluarga": kkC.text.trim(),
      "tempat_lahir": tempatLahirC.text.trim(),
      "tanggal_lahir": tanggalLahirC.text.trim(),
      "pendidikan_terakhir": pendidikanC.text.trim(),
      "nama_sekolah": sekolahC.text.trim(),
      "kejuruan": kejuruanC.text.trim(),
      "nomor_hp": hpC.text.trim(),
      "email": emailC.text.trim(),
      "aktivitas_saat_ini": aktivitasC.text.trim(),
      "status": statusC.value ?? "Daftar",
};

    bool success = await studentC.updateStudent(studentId, data);
    if (success) {
      Get.snackbar("Sukses", "Data berhasil diperbarui");
      // Get.back(); // kembali ke StudentListView
      Get.toNamed('/students');
      studentC.fetchMyStudent(); // refresh list
    }
  }
}
