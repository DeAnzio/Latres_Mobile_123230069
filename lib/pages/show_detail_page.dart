import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/favorite_controller.dart';
import '../controllers/show_detail_controller.dart';

class ShowDetailPage extends StatelessWidget {
  const ShowDetailPage({super.key, required this.showId});

  final int showId;

  String _stripHtml(String value) {
    return value.replaceAll(RegExp(r'<[^>]*>'), '').replaceAll('&amp;', '&');
  }

  Future<void> _toggleFavorite(
    Map<String, dynamic> show,
    FavoriteController favoriteController,
  ) async {
    final id = show['id'] as int;
    if (favoriteController.isFavorite(id)) {
      await favoriteController.removeFavorite(id);
    } else {
      await favoriteController.addFavorite(show);
    }
  }

  @override
  Widget build(BuildContext context) {
    final detailController = Get.put(
      ShowDetailController(showId),
      tag: showId.toString(),
    );
    final favoriteController = Get.find<FavoriteController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Show')),
      body: Obx(() {
        if (detailController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (detailController.errorMessage.value.isNotEmpty) {
          return Center(
            child: Text(
              'Terjadi kesalahan: ${detailController.errorMessage.value}',
            ),
          );
        }

        final show = detailController.show;
        final imageUrl = show['image']?['original'] as String?;
        final rating = show['rating']?['average']?.toString() ?? '-';
        final genres = (show['genres'] as List).join(', ');
        final summary =
            _stripHtml(show['summary'] as String? ?? 'Belum ada ringkasan.');
        final isFavorite = favoriteController.isFavorite(show['id'] as int);

        return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: AspectRatio(
                    aspectRatio: 0.72,
                    child: imageUrl == null
                        ? const ColoredBox(
                            color: Colors.black12,
                            child: Icon(Icons.image_not_supported_outlined),
                          )
                        : Image.network(imageUrl, fit: BoxFit.cover),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        show['name'] as String,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                    IconButton.filledTonal(
                      onPressed: () => _toggleFavorite(show, favoriteController),
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star_rounded, color: Colors.amber),
                    const SizedBox(width: 6),
                    Text('Rating: $rating'),
                  ],
                ),
                const SizedBox(height: 8),
                Text('Genre: ${genres.isEmpty ? '-' : genres}'),
                const SizedBox(height: 20),
                Text('Overview', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(summary),
              ],
            ),
        );
      }),
    );
  }
}
