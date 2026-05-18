import 'package:get/get.dart';

import '../services/tvmaze_service.dart';

class ShowDetailController extends GetxController {
  ShowDetailController(this.showId);

  final int showId;
  final show = <String, dynamic>{}.obs;
  final isLoading = true.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchDetail();
  }

  Future<void> fetchDetail() async {
    try {
      isLoading.value = true;
      show.assignAll(await TvMazeService.fetchShowDetail(showId));
      errorMessage.value = '';
    } catch (error) {
      errorMessage.value = error.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
