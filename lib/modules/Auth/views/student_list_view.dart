import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pendaftaran_app/modules/Auth/controllers/student_controller.dart';

class StudentListView extends StatelessWidget {
  const StudentListView({super.key});

  @override
  Widget build(BuildContext context) {
final StudentController studentController = Get.put(StudentController());

    // hanya ambil data student sesuai user login
studentController.fetchMyStudent();

    return Scaffold(
      appBar: AppBar(title: const Text("Data Pendaftaran Saya")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed('/profile');
        },
        child: const Icon(Icons.add),
      ),
      body: Obx(() {
        if (studentController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (studentController.students.isEmpty) {
          return const Center(child: Text("Belum ada data pendaftaran"));
        }

        return ListView.builder(
          itemCount: studentController.students.length,
          itemBuilder: (context, index) {
            final s = studentController.students[index];
            return ListTile(
              title: Text(s["nama_lengkap"] ?? ""),
              subtitle: Text(
                "Jurusan: ${s["id_majore"] == 1 ? 'Operator Komputer' : (s["id_majore"] == 2 ? 'Web Programming' : (s['id_majore'] == 3 ? 'Bahasa Korea' : 'Jaringan Komputer'))}",
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () {
                      Get.toNamed("/update", arguments: s);
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      final confirm = await Get.dialog(
                        AlertDialog(
                          title: const Text("Hapus Data"),
                          content: Text(
                            "Yakin mau hapus ${s['nama_lengkap']}?",
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Get.back(result: false),
                              child: const Text("Batal"),
                            ),
                            ElevatedButton(
                              onPressed: () => Get.back(result: true),
                              child: const Text("Hapus"),
                            ),
                          ],
                        ),
                      );

                      if (confirm == true) {
                        bool success = await studentController.deleteStudent(
                          s["id"],
                        );
                        if (success) {
                          studentController.fetchMyStudent(); // refresh
                          Get.snackbar("Sukses", "Data berhasil dihapus");
                        }
                      }
                    },
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
