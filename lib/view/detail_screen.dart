import 'package:flutter/material.dart';
import '../model/post_model.dart';

class DetailScreen extends StatelessWidget {
  final Post post;
  DetailScreen({required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Post Details'),
        centerTitle: true,
        backgroundColor: Colors.grey.shade400,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          color: Colors.white,
          shadowColor: Colors.deepPurple.withOpacity(0.2),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Title",style: TextStyle(
                    fontSize: 20,color:Colors.grey,fontWeight: FontWeight.bold
                ),),
                Text(
                  post.title,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                SizedBox(height: 12),
                Divider(color: Colors.deepPurpleAccent),
                SizedBox(height: 12),
                Text("Body",style: TextStyle(
                  fontSize: 20,color:Colors.deepPurple,fontWeight: FontWeight.bold
                ),),
                Text(
                  post.body,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.5,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
