import 'package:get/get.dart';
import '../models/user_model.dart';
import '../services/storage_service.dart';
import '../views/home_view.dart';
import '../views/login_view.dart';
import 'favorites_controller.dart';
import 'home_controller.dart';

class Session {
  static User? user;

  static void start(User u) {
    user = u;
    Get.put(FavoritesController());
    Get.put(HomeController());
    Get.offAll(() => const HomeView());
  }

  static Future<void> logout() async {
    await Get.find<StorageService>().clear();
    user = null;
    Get.offAll(() => const LoginView());
    Get.delete<HomeController>(force: true);
    Get.delete<FavoritesController>(force: true);
  }
}
