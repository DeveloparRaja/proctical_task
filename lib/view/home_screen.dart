import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../controller/post_controller.dart';
import '../model/post_model.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final PostController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(),

      appBar: AppBar(
        title: Text('Posts Timer App'),
        centerTitle: true,
        backgroundColor: Colors.grey.shade400,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
      ),

      body: Obx(() {
        if (controller.posts.isEmpty) {
          return Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          padding: EdgeInsets.symmetric(vertical: 12),
          itemCount: controller.posts.length,
          itemBuilder: (context, index) {
            Post post = controller.posts[index];

            return VisibilityDetector(
              key: Key("post_${post.id}"),

              onVisibilityChanged: (info) {
                if (info.visibleFraction > 0.5) {
                  post.isVisible = true;
                  controller.resumePost(post);
                } else {
                  post.isVisible = false;
                  controller.pausePost(post);
                }
                controller.posts.refresh();
              },

              child: GestureDetector(
                onTap: () {
                  controller.pausePost(post);
                  controller.markRead(post);
                  Get.to(() => DetailScreen(post: post));
                },

                child: Card(
                  elevation: 3,
                  margin: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  color: post.isRead ? Colors.white : Colors.yellow[100],

                  child: Padding(
                    padding: const EdgeInsets.all(16.0),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            post.title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: post.isRead
                                  ? FontWeight.normal
                                  : FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),

                        Row(
                          children: [
                            Icon(Icons.timer, color: Colors.deepPurple),
                            SizedBox(width: 6),

                            Text(
                              "${post.remainingSeconds}s",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.deepPurple,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
