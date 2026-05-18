import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import 'show_detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Shows')),
      body: Obx(() {
        final controller = Get.find<HomeController>();

        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Text('Terjadi kesalahan: ${controller.errorMessage.value}'),
          );
        }

        final shows = controller.shows;

        return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.68,
            ),
            itemCount: shows.length,
            itemBuilder: (context, index) {
              final show = shows[index] as Map<String, dynamic>;
              final imageUrl = show['image']?['medium'] as String?;
              final rating = show['rating']?['average']?.toString() ?? '-';

              return InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () {
                  Get.to(() => ShowDetailPage(showId: show['id'] as int));
                },
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  elevation: 0,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: imageUrl == null
                            ? const ColoredBox(
                                color: Colors.black12,
                                child: Icon(Icons.image_not_supported_outlined),
                              )
                            : Image.network(imageUrl, fit: BoxFit.cover),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              show['name'] as String,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(
                                  Icons.star_rounded,
                                  size: 18,
                                  color: Colors.amber,
                                ),
                                const SizedBox(width: 4),
                                Text(rating),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
        );
      }),
    );
  }
}
