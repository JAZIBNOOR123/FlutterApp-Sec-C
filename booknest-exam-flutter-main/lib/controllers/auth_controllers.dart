import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/api_endpoints.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import '../widgets/common.dart';
import '../views/login_view.dart';
import 'session.dart';

class SplashController extends GetxController {
  final error = ''.obs;

  @override
  void onReady() {
    super.onReady();
    check();
  }

  Future<void> check() async {
    error.value = '';
    await Future.delayed(const Duration(seconds: 1));
    if (Get.find<StorageService>().token == null) {
      Get.offAll(() => const LoginView());
      return;
    }
    try {
      final data = await ApiService.send('GET', ApiEndpoints.me);
      Session.start(User.fromJson(data['user']));
    } on ApiException catch (e) {
      if (e.status != 401) error.value = e.message; // 401 already logged out
    }
  }
}

class LoginController extends GetxController {
  final email = TextEditingController(), password = TextEditingController();
  final remember = true.obs, hidden = true.obs, loading = false.obs;

  Future<void> login() async {
    if (loading.value) return;
    final mail = email.text.trim();
    if (mail.isEmpty || password.text.isEmpty) return toast('Enter email and password');
    if (!GetUtils.isEmail(mail)) return toast('Enter a valid email');
    loading.value = true;
    try {
      final data = await ApiService.send('POST', ApiEndpoints.login,
          auth: false, body: {'email': mail, 'password': password.text});
      await Get.find<StorageService>().save(data['accessToken'], remember.value);
      Session.start(User.fromJson(data['user']));
    } on ApiException catch (e) {
      toast(e.message);
    } finally {
      loading.value = false;
    }
  }

  @override
  void onClose() {
    email.dispose();
    password.dispose();
    super.onClose();
  }
}

class SignUpController extends GetxController {
  final name = TextEditingController(), email = TextEditingController();
  final password = TextEditingController(), confirm = TextEditingController();
  final hidden = true.obs, hiddenConfirm = true.obs, loading = false.obs;

  Future<void> signUp() async {
    if (loading.value) return;
    final n = name.text.trim(), mail = email.text.trim(), pass = password.text;
    if (n.isEmpty || mail.isEmpty || pass.isEmpty || confirm.text.isEmpty) {
      return toast('All fields are required');
    }
    if (!GetUtils.isEmail(mail)) return toast('Enter a valid email');
    if (pass.length < 6) return toast('Password must be at least 6 characters');
    if (pass != confirm.text) return toast('Passwords do not match');
    loading.value = true;
    try {
      await ApiService.send('POST', ApiEndpoints.register,
          auth: false, body: {'name': n, 'email': mail, 'password': pass});
      if (isClosed) return;
      Get.closeAllSnackbars();
      Get.back();
      toast('Account created. Please log in.');
    } on ApiException catch (e) {
      toast(e.message);
    } finally {
      loading.value = false;
    }
  }

  @override
  void onClose() {
    for (final c in [name, email, password, confirm]) {
      c.dispose();
    }
    super.onClose();
  }
}
