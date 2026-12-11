import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';
import '../controllers/favorites_controller.dart';
import '../controllers/session.dart';
import '../widgets/common.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final fav = Get.find<FavoritesController>();
    final user = Session.user;
    return ListView(padding: const EdgeInsets.all(16), children: [
      const Text('Profile', style: titleStyle),
      const SizedBox(height: 24),
      CircleAvatar(
          radius: 40,
          backgroundColor: AppColors.primary,
          child: Text(user?.initials ?? '', style: const TextStyle(color: Colors.white, fontSize: 24))),
      const SizedBox(height: 12),
      Center(child: Text(user?.name ?? '', style: titleStyle)),
      Center(child: Text(user?.email ?? '', style: greyStyle)),
      const SizedBox(height: 24),
      ListTile(
        tileColor: Colors.white,
        leading: const Icon(Icons.bookmark, color: AppColors.primary),
        title: const Text('Saved books'),
        trailing: Obx(() => Text('${fav.books.length}')),
      ),
      const SizedBox(height: 24),
      const AppButton('Logout', Session.logout, outlined: true),
    ]);
  }
}
