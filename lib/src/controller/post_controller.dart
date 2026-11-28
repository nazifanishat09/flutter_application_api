import 'package:flutter_application_api/src/models/user_post_model.dart';
import 'package:flutter_application_api/src/service/api_service.dart';
import 'package:get/get.dart';

class PostController extends GetxController {
  final ApiService apiService = ApiService();

  RxList<PostModel> postList = <PostModel>[].obs;

  var isLoading = true.obs;

  Rx<String> errorMassege = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    try {
      isLoading.value = true;
      errorMassege.value = '';

      final response = await apiService.getData();

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        postList.value = data.map((json) => PostModel.fromJson(json)).toList();
      }
    } catch (e) {
      errorMassege.value = e.toString();
    } finally {
      isLoading(false);
    }
  }
}
