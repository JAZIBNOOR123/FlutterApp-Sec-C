import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService extends GetxService {
  late SharedPreferences _p;
  String? token; // memory copy

  Future<StorageService> init() async {
    _p = await SharedPreferences.getInstance();
    if (_p.getBool('remember') ?? false) token = _p.getString('token');
    return this;
  }

  Future<void> save(String t, bool remember) async {
    await clear();
    token = t;
    if (remember) {
      await _p.setBool('remember', true);
      await _p.setString('token', t);
    }
  }

  Future<void> clear() async {
    token = null;
    await _p.remove('remember');
    await _p.remove('token');
  }
}
