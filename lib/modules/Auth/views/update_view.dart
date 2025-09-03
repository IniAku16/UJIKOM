import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pendaftaran_app/modules/Auth/controllers/update_controllers.dart';
// import '../controllers/auth_controller.dart';


class UpdateView extends StatelessWidget {
  final updateC = Get.put(UpdateController());
  // final authC = Get.find<AuthController>();

  UpdateView({super.key});

  @override
  Widget build(BuildContext context) {
    // ambil data yang dikirim dari StudentListView
    final student = Get.arguments as Map<String, dynamic>;
updateC.setData(student);

    // String? jurusan;
    // String? gender;
// String? status;

    return Scaffold(
      appBar: AppBar(title: const Text("Update Data")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔹 Pilih Jurusan
            Obx(
              () => DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: "Pilih Jurusan"),
                value: updateC.id_majoreC.value, // set default value
                items: const [
                  DropdownMenuItem(
                    value: "1",
                    child: Text("Operator Komputer"),
                  ),
                  DropdownMenuItem(value: "2", child: Text("Web Programming")),
                  DropdownMenuItem(value: "3", child: Text("Bahasa Korea")),
                  DropdownMenuItem(
                    value: "4",
                    child: Text("Jaringan Komputer"),
                  ),
                ],
                onChanged: (val) => updateC.id_majoreC.value = val,
              ),
            ),

            TextFormField(
              controller: updateC.namaC,
              decoration: const InputDecoration(labelText: "Nama Lengkap"),
            ),
            TextFormField(
              controller: updateC.nikC,
              decoration: const InputDecoration(labelText: "NIK"),
            ),
            TextFormField(
              controller: updateC.kkC,
              decoration: const InputDecoration(labelText: "Kartu Keluarga"),
            ),
            Obx(
              () => DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: "Jenis Kelamin"),
                value: updateC.jenis_kelaminC.value, //set default
                items: const [
                  DropdownMenuItem(
                    value: "Laki-laki",
                    child: Text("Laki-laki"),
                  ),
                  DropdownMenuItem(
                    value: "Perempuan",
                    child: Text("Perempuan"),
                  ),
                ],
                onChanged: (val) => updateC.jenis_kelaminC.value = val,
              ),
            ),
            TextFormField(
              controller: updateC.tempatLahirC,
              decoration: const InputDecoration(labelText: "Tempat Lahir"),
            ),
            TextFormField(
              controller: updateC.tanggalLahirC,
              decoration: const InputDecoration(labelText: "Tanggal Lahir"),
            ),
            TextFormField(
              controller: updateC.pendidikanC,
              decoration: const InputDecoration(
                labelText: "Pendidikan Terakhir",
              ),
            ),
            TextFormField(
              controller: updateC.sekolahC,
              decoration: const InputDecoration(labelText: "Nama Sekolah"),
            ),
            TextFormField(
              controller: updateC.kejuruanC,
              decoration: const InputDecoration(labelText: "Kejuruan"),
            ),
            TextFormField(
              controller: updateC.hpC,
              decoration: const InputDecoration(labelText: "Nomor HP"),
            ),
            TextFormField(
              controller: updateC.emailC,
              readOnly: true,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextFormField(
              controller: updateC.aktivitasC,
              decoration: const InputDecoration(
                labelText: "Aktivitas Saat Ini",
              ),
            ),
            Obx(
              () => DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: "Status"),
                value: updateC.statusC.value, //default
                items: const [
                  DropdownMenuItem(value: "daftar", child: Text("Daftar")),
                  DropdownMenuItem(value: "lolos", child: Text("Lolos")),
                  DropdownMenuItem(
                    value: "tidak lolos",
                    child: Text("Tidak Lolos"),
                  ),
                ],
                onChanged: (val) => updateC.statusC.value = val,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => updateC.updateData(),
              child: const Text("SIMPAN PERUBAHAN"),
              // // TODO: bikin fungsi update API
              // print("➡️ Update data dikirim ke server");
            ),
          ],
        ),
      ),
    );
  }
}
