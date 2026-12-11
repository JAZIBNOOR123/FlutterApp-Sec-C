import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/favorites_controller.dart';
import '../models/book_model.dart';
import '../widgets/book_widgets.dart';
import '../widgets/common.dart';

class DetailsView extends StatelessWidget {
  final Book book;
  const DetailsView(this.book, {super.key});

  @override
  Widget build(BuildContext context) {
    final fav = Get.find<FavoritesController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Book Details'), centerTitle: true),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Center(child: Cover(book.cover, 140, 210)),
        const SizedBox(height: 16),
        Text(book.title, style: titleStyle, textAlign: TextAlign.center),
        Text(book.author, style: greyStyle, textAlign: TextAlign.center),
        const SizedBox(height: 16),
        Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          Text('★ ${book.rating}\nRating', textAlign: TextAlign.center),
          Text('${book.genre}\nGenre', textAlign: TextAlign.center),
          Text('${book.pages}\nPages', textAlign: TextAlign.center),
        ]),
        const SizedBox(height: 20),
        const Text('Description', style: TextStyle(fontWeight: FontWeight.bold)),
        Text(book.description, style: greyStyle),
      ]),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Obx(() {
            final saved = fav.isSaved(book.id);
            return AppButton(saved ? 'Remove from Saved' : 'Save Book', () => fav.toggle(book),
                outlined: saved, loading: fav.pending.contains(book.id));
          }),
        ),
      ),
    );
  }
}
