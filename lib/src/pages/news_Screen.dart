import 'package:flutter/material.dart';
import 'package:flutter_application_api/src/controller/post_controller.dart';
import 'package:get/get.dart';

class NewsScreen extends StatelessWidget {
  NewsScreen({super.key});
  final PostController postController = Get.put(PostController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('News Screen')),

      body: Obx(() {
        if (postController.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        if (postController.errorMassege.isNotEmpty) {
          return Center(child: Text(postController.errorMassege.value));
        }
        return ListView.builder(
          itemCount: postController.postList.length,
          itemBuilder: (context, index) {
            final post = postController.postList[index];
            return Container(
              height: 350,
              width: Get.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: Column(
                children: [
                  Container(
                    height: 200,
                    width: Get.width,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                      child: Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3h194A-ekAG2SHA45tdCkefP4CfQCoxSvdHb_7NeQ5Q&s=10',
                        fit: BoxFit.cover,
                        height: 200,
                      ),
                    ),
                  ),
                  Text(post.id.toString()),
                  Text(
                    post.title,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    post.body,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
