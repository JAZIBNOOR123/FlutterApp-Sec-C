import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../controllers/favorites_controller.dart';
import '../models/book_model.dart';
import '../views/details_view.dart';
import 'common.dart';

class Cover extends StatelessWidget {
  final String url;
  final double width, height;
  const Cover(this.url, this.width, this.height, {super.key});

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: Image.network(url,
            width: width,
            height: height,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) =>
                Image.asset(AppAssets.placeholder, width: width, height: height)),
      );
}

class BookCard extends StatelessWidget {
  final Book book;
  const BookCard(this.book, {super.key});

  @override
  Widget build(BuildContext context) {
    final fav = Get.find<FavoritesController>();
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => Get.to(() => DetailsView(book)),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(children: [
            Cover(book.cover, 50, 75),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(book.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(book.author, style: greyStyle),
                Text('★ ${book.rating}'),
              ]),
            ),
            Obx(() => IconButton(
                  onPressed: fav.pending.contains(book.id) ? null : () => fav.toggle(book),
                  color: AppColors.primary,
                  icon: Icon(fav.isSaved(book.id) ? Icons.bookmark : Icons.bookmark_border),
                )),
          ]),
        ),
      ),
    );
  }
}
