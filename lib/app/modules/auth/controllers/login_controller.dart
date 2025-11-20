import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData;
import 'package:venuze/app/data/services/api_services.dart';
import 'package:venuze/app/routes/app_routes.dart';
import 'package:venuze/app/utils/constants/api_constants.dart';

class LoginController extends GetxController {
  final RxBool isChecked = false.obs;
  void setChecked(bool value) => isChecked.value = value;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final RxBool isLoading = false.obs;


  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar('Error', 'Please enter email and password',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isLoading.value = true;
    try {
      final form = FormData.fromMap({
        'email': email,
        'password': password,
      });

      final response = await APIService.instance.request(
        ApiConstants.loginEndPoint,
        DioMethod.post,
        formData: form,
        contentType: 'multipart/form-data',
      );


      final data = response.data;
      String? token;
      if (data is Map<String, dynamic>) {
        token = data['token']?.toString() ??
            (data['access_token']?.toString()) ??
            (data['data'] is Map ? data['data']['token']?.toString() : null) ??
            (data['data'] is Map ? data['data']['access_token']?.toString() : null);
      }

      if (response.statusCode == 200) {

        Get.offAllNamed(AppRoutes.dashboard);
      } else {
        final message = (data is Map && (data['message'] != null))
            ? data['message'].toString()
            : 'Login failed';
        Get.snackbar('Login Failed', message, snackPosition: SnackPosition.BOTTOM);
      }
    } on DioException catch (e) {
      String msg = 'Something went wrong';
      if (e.response != null && e.response?.data != null) {
        final resp = e.response!.data;
        if (resp is Map && resp['message'] != null) {
          msg = resp['message'].toString();
        } else if (resp is String) {
          msg = resp;
        }
      } else {
        msg = e.message.toString();
      }
      Get.snackbar('Error', msg, snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }


  void fillTestCredentials() {
    emailController.text = 'fiju705+premier@gmail.com';
    passwordController.text = '12345678';
  }
}