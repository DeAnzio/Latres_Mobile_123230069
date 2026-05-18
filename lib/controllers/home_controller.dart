import 'package:get/get.dart';

import '../services/tvmaze_service.dart';

class HomeController extends GetxController {
  final shows = <dynamic>[].obs;
  final isLoading = true.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchShows();
  }

  Future<void> fetchShows() async {
    try {
      isLoading.value = true;
      shows.assignAll(await TvMazeService.fetchShows());
      errorMessage.value = '';
    } catch (error) {
      errorMessage.value = error.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
