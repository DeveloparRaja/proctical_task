import 'dart:convert';
import 'dart:async';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import '../model/post_model.dart';
import 'dart:math';

class PostController extends GetxController {
  var posts = <Post>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadPosts();
    startMasterTimer();
  }

  Future<void> loadPosts() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? storedPosts = prefs.getStringList('posts');

    if (storedPosts != null) {
      posts.value = storedPosts.map((p) {
        return Post.fromJson(json.decode(p));
      }).toList();
    }

    var url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    var response = await http.get(url);

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);

      posts.value = data.map((jsonData) {
        return Post(
          id: jsonData['id'],
          title: jsonData['title'],
          body: jsonData['body'],
          remainingSeconds: Random().nextInt(20) + 10,
        );
      }).toList();

      saveToLocal();
    }
  }

  void markRead(Post post) {
    post.isRead = true;
    posts.refresh();
    saveToLocal();
  }

  void saveToLocal() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> stringList =
    posts.map((p) => json.encode(p.toJson())).toList();
    prefs.setStringList('posts', stringList);
  }

  void pausePost(Post post) {
    post.isPaused = true;
    posts.refresh();
  }


  void resumePost(Post post) {
    post.isPaused = false;
    posts.refresh();
  }
  void startMasterTimer() {
    Timer.periodic(Duration(seconds: 1), (timer) {
      for (var post in posts) {
        if (post.isVisible && !post.isPaused) {
          if (post.remainingSeconds > 0) {
            post.remainingSeconds--;
          }
        }
      }
      posts.refresh();
    });
  }
}
