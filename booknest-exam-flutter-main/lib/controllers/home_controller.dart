import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/api_endpoints.dart';
import '../models/book_model.dart';
import '../services/api_service.dart';

class HomeController extends GetxController {
  final books = <Book>[].obs;
  final loading = false.obs, loadingMore = false.obs;
  final error = ''.obs, moreError = ''.obs;
  final tab = 0.obs;
  final search = TextEditingController();
  final scroll = ScrollController();
  int _page = 1, _request = 0;
  bool _hasNext = true;
  String _query = '';
  Timer? _debounce;

  @override
  void onInit() {
    super.onInit();
    scroll.addListener(() {
      if (scroll.position.extentAfter < 50 && moreError.isEmpty) loadMore();
    });
    load();
  }

  void onSearch(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (text.trim() == _query) return;
      _query = text.trim();
      load();
    });
  }

  Future<Map<String, dynamic>> _fetch(int page) =>
      ApiService.send('GET', ApiEndpoints.books, query: {
        'page': '$page',
        'limit': '10',
        if (_query.isNotEmpty) 'search': _query,
      });

  List<Book> _parse(Map<String, dynamic> d) =>
      (d['books'] as List).map((j) => Book.fromJson(j)).toList();

  Future<void> load() async {
    final id = ++_request; // older responses are ignored
    _page = 1;
    books.clear();
    error.value = moreError.value = '';
    loadingMore.value = false;
    loading.value = true;
    try {
      final data = await _fetch(1);
      if (id != _request || isClosed) return;
      books.assignAll(_parse(data));
      _hasNext = data['pagination']['hasNextPage'] == true;
    } on ApiException catch (e) {
      if (id == _request) error.value = e.message;
    }
    if (id == _request) loading.value = false;
  }

  Future<void> loadMore() async {
    if (loading.value || loadingMore.value || !_hasNext || books.isEmpty) return;
    final id = _request;
    loadingMore.value = true;
    moreError.value = '';
    try {
      final data = await _fetch(_page + 1);
      if (id != _request || isClosed) return;
      books.addAll(_parse(data));
      _page++;
      _hasNext = data['pagination']['hasNextPage'] == true;
    } on ApiException catch (e) {
      if (id == _request) moreError.value = e.message;
    }
    if (id == _request) loadingMore.value = false;
  }

  @override
  void onClose() {
    _debounce?.cancel();
    search.dispose();
    scroll.dispose();
    super.onClose();
  }
}
