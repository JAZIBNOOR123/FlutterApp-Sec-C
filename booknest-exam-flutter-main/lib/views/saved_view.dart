import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/favorites_controller.dart';
import '../widgets/book_widgets.dart';
import '../widgets/common.dart';

class SavedView extends StatelessWidget {
  const SavedView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FavoritesController>();
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Saved Books', style: titleStyle),
        Obx(() => Text('${c.books.length} saved books', style: greyStyle)),
        const SizedBox(height: 16),
        Expanded(child: Obx(() {
          if (c.loading.value) return const Center(child: CircularProgressIndicator());
          if (c.error.isNotEmpty) {
            return Message("Couldn't load saved books", c.error.value, onRetry: c.load);
          }
          if (c.books.isEmpty) {
            return const Message('No saved books yet', 'Tap the bookmark on any book to save it here.');
          }
          final list = c.books.toList();
          return ListView.builder(
              itemCount: list.length, itemBuilder: (_, i) => BookCard(list[i]));
        })),
      ]),
    );
  }
}
