import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pendaftaran_app/layout/authenticated_layout.dart';
import 'package:pendaftaran_app/modules/Auth/controllers/auth_controller.dart';
import 'package:pendaftaran_app/modules/Auth/controllers/student_controller.dart';
import 'package:pendaftaran_app/modules/Auth/views/EndForm_View.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();
    final StudentController studentController = Get.put(StudentController());

    // Controller Input
    final TextEditingController namaC = TextEditingController();
    final TextEditingController nikC = TextEditingController();
    final TextEditingController kkC = TextEditingController();
    final TextEditingController tempatLahirC = TextEditingController();
    final TextEditingController tgllahirC = TextEditingController();
    final TextEditingController pendidikanC = TextEditingController();
    final TextEditingController sekolahC = TextEditingController();
    final TextEditingController kejuruanC = TextEditingController();
    final TextEditingController hpC = TextEditingController();
    final TextEditingController aktivitasC = TextEditingController();

    // Variabel yang akan diisi dari dropdown
    final RxnString jurusan = RxnString();
    final RxnString gender = RxnString();
    final RxnString status = RxnString();

    return AuthenticatedLayout(
      appBar: AppBar(title: const Text("Form Pendaftaran")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: "Form Pendaftaran"),
              items: const [
                DropdownMenuItem(value: "1", child: Text("Operator Komputer")),
                DropdownMenuItem(value: "2", child: Text("Programing")),
                DropdownMenuItem(value: "3", child: Text("Bahasa Korea")),
                DropdownMenuItem(value: "4", child: Text("Jaringan Komputer")),
              ],
              onChanged: (val) => jurusan.value = val,
            ),
            TextFormField(
              controller: namaC,
              decoration: const InputDecoration(labelText: "Nama Lengkap"),
            ),
            TextFormField(
              controller: nikC,
              decoration: const InputDecoration(labelText: "NIK"),
            ),
            TextFormField(
              controller: kkC,
              decoration: const InputDecoration(labelText: "Kartu Keluarga"),
            ),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: "Jenis Kelamin"),
              items: const [
                DropdownMenuItem(value: "Laki-laki", child: Text("Laki-laki")),
                DropdownMenuItem(value: "Perempuan", child: Text("Perempuan")),
              ],
              onChanged: (val) => gender.value = val,
            ),
            TextFormField(
              controller: tempatLahirC,
              decoration: const InputDecoration(labelText: "Tempat Lahir"),
            ),
            TextFormField(
              controller: tgllahirC,
              decoration: const InputDecoration(labelText: "Tanggal Lahir"),
            ),
            TextFormField(
              controller: pendidikanC,
              decoration: const InputDecoration(
                labelText: "Pendidikan Terakhir",
              ),
            ),
            TextFormField(
              controller: sekolahC,
              decoration: const InputDecoration(labelText: "Nama Sekolah"),
            ),
            TextFormField(
              controller: kejuruanC,
              decoration: const InputDecoration(labelText: "Kejuruan"),
            ),
            TextFormField(
              controller: hpC,
              decoration: const InputDecoration(labelText: "No. Hp"),
            ),
            TextFormField(
              controller: authController.emailC, readOnly:  true,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextFormField(
              controller: aktivitasC,
              decoration: const InputDecoration(
                labelText: "Aktivitas Saat Ini",
              ),
            ),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: "Status"),
              items: const [
                DropdownMenuItem(value: "daftar", child: Text("Daftar")),
                DropdownMenuItem(value: "lolos", child: Text("Lolos")),
                DropdownMenuItem(
                  value: "tidak lolos",
                  child: Text("Tidak Lolos"),
                ),
              ],
              onChanged: (val) => status.value = val,
            ),
            const SizedBox(height: 20),
            Obx(
              () => SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: studentController.isLoading.value
                      ? null
                      : () async {
                          final data = {
                            'id_majore': jurusan.value,
                            'nama_lengkap': namaC.text,
                            'nik': nikC.text,
                            'kartu_keluarga': kkC.text,
                            'jenis_kelamin': gender.value,
                            'tempat_lahir': tempatLahirC.text,
                            'tanggal_lahir': tgllahirC.text,
                            'pendidikan_terakhir': pendidikanC.text,
                            'nama_sekolah': sekolahC.text,
                            'kejuruan': kejuruanC.text,
                            'nomor_hp': hpC.text,
                            'email': authController.emailC.text,
                            'aktivitas_saat_ini': aktivitasC.text,
                            'status': status.value,
                          };

                          final success = await studentController.storeStudent(
                            data,
                          );
                          if (success) {
                            Get.snackbar("Sukses", "Data Berhasil Dikirim");
                            Get.offAll(() => const EndFormView());
                          }
                        },
                  child: studentController.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Kirim'),                
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
