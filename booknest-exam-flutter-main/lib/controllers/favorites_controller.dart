import 'package:get/get.dart';
import '../constants/api_endpoints.dart';
import '../models/book_model.dart';
import '../services/api_service.dart';
import '../widgets/common.dart';

class FavoritesController extends GetxController {
  final books = <Book>[].obs;
  final pending = <int>{}.obs;
  final loading = false.obs;
  final error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  bool isSaved(int id) => books.any((b) => b.id == id);

  Future<void> load() async {
    loading.value = true;
    error.value = '';
    try {
      final data = await ApiService.send('GET', ApiEndpoints.favorites);
      if (isClosed) return;
      books.assignAll((data['books'] as List).map((j) => Book.fromJson(j)));
    } on ApiException catch (e) {
      error.value = e.message;
    }
    loading.value = false;
  }

  Future<void> toggle(Book book) async {
    if (loading.value || pending.contains(book.id)) return;
    pending.add(book.id);
    try {
      if (isSaved(book.id)) {
        await ApiService.send('DELETE', '${ApiEndpoints.favorites}/${book.id}');
        books.removeWhere((b) => b.id == book.id);
      } else {
        await ApiService.send('POST', ApiEndpoints.favorites, body: {'bookId': book.id});
        if (!isSaved(book.id)) books.add(book);
      }
    } on ApiException catch (e) {
      if (!isClosed) {
        toast(e.message);
        if (e.status == 404 || e.status == 409) load(); // resync with server
      }
    } finally {
      pending.remove(book.id);
    }
  }
}
