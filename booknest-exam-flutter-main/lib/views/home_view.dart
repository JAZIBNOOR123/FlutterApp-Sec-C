import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../controllers/session.dart';
import '../widgets/book_widgets.dart';
import '../widgets/common.dart';
import 'profile_view.dart';
import 'saved_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<HomeController>();
    return Obx(() => Scaffold(
          body: SafeArea(
            child: IndexedStack(
              index: c.tab.value,
              children: [_catalog(c), const SavedView(), const ProfileView()],
            ),
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: c.tab.value,
            onDestinationSelected: (i) => c.tab.value = i,
            destinations: const [
              NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
              NavigationDestination(icon: Icon(Icons.bookmark_border), label: 'Saved'),
              NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
            ],
          ),
        ));
  }

  Widget _catalog(HomeController c) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Hello, ${Session.user?.name ?? ''}', style: titleStyle),
          const Text('What will you read today?', style: greyStyle),
          const SizedBox(height: 16),
          TextField(
            controller: c.search,
            onChanged: c.onSearch,
            decoration: InputDecoration(
              hintText: 'Search by title or author',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    c.search.clear();
                    c.onSearch('');
                  }),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(child: Obx(() {
            if (c.loading.value) return const Center(child: CircularProgressIndicator());
            if (c.error.isNotEmpty) {
              return Message("Couldn't load books", c.error.value, onRetry: c.load);
            }
            if (c.books.isEmpty) return const Message('No books found', 'Try another search.');
            final count = c.books.length;
            final more = c.loadingMore.value;
            final failed = c.moreError.isNotEmpty;
            return ListView.builder(
              controller: c.scroll,
              itemCount: count + 1,
              itemBuilder: (_, i) {
                if (i < count) return BookCard(c.books[i]);
                if (more) {
                  return const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(child: CircularProgressIndicator()));
                }
                if (failed) {
                  return TextButton(
                      onPressed: c.loadMore,
                      child: const Text("Couldn't load more books. Retry"));
                }
                return const SizedBox(height: 16);
              },
            );
          })),
        ]),
      );
}
