import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StudentController extends GetxController {
  final Dio _dio = Dio(BaseOptions(baseUrl: "http://127.0.0.1:8000/api"));

  var isLoading = false.obs;
  var students = <Map<String, dynamic>>[].obs;

  Future<bool> storeStudent(Map<String, dynamic> data) async {
    isLoading.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");

      final response = await _dio.post(
        "/students", // <- sudah pakai apiResource
        data: data,
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        // optional: tampilkan snack kecil
        // Get.snackbar("Sukses", "Data siswa berhasil disimpan!", snackPosition: SnackPosition.BOTTOM);
        return true; // ⬅️ berhasil
      }
    } on DioException catch (e) {
      // ringkas error handling (punya versi panjang sebelumnya juga boleh)
      String msg = "Terjadi kesalahan";
      final ed = e.response?.data;
      if (ed is String && ed.contains("<!DOCTYPE html>")) {
        msg = "Server mengembalikan HTML, periksa endpoint/token!";
      } else if (ed is Map && ed['message'] != null) {
        msg = ed['message'].toString();
      } else if (ed != null) {
        msg = ed.toString();
      } else {
        msg = e.message ?? msg;
      }
      // if (msg.length > 200) msg = msg.substring(0, 200) + "...";
      Get.snackbar("Error", msg, snackPosition: SnackPosition.BOTTOM);
      return false; // ⬅️ gagal
    } finally {
      isLoading.value = false;
    }
    return false; // ⬅️ default gagal
  }

  Future<void> fetchMyStudent() async {
    isLoading.value = true;

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      final email = prefs.getString("email");

      if (email == null) {
        Get.snackbar("Error", "Email tidak ditemukan di session");
        return;
      }

      final response = await _dio.get(
        "/students/email/$email",
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
        ),
      );

      if (response.statusCode == 200 && response.data["status"] == true) {
        final data = response.data["data"];
        students.value = [data];
      } else {
        students.value = [];
      }
    } on DioException catch (e) {
      Get.snackbar("Error", e.message ?? "Gagal mengambil data");
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> updateStudent(int id, Map<String, dynamic> data) async {
    isLoading.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");

      final response = await _dio.put(
        "/students/$id", // API Laravel resource
        data: data,
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
        ),
      );

      return response.statusCode == 200;
    } on DioException catch (e) {
      Get.snackbar("Error", e.message ?? "Gagal update");
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> deleteStudent(int id) async {
    isLoading.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");

      final response = await _dio.delete(
        "/students/$id",
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
        ),
      );

      students.value = [];
      return response.statusCode == 200;
    } on DioException catch (e) {
      Get.snackbar("Error", e.message ?? "Gagal hapus data");
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
