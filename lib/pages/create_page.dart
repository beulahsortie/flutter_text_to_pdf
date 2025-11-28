import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../username_provider.dart';
import 'posts_page.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'bottom_nav.dart';

class CreatePage extends StatefulWidget {
  @override
  State<CreatePage> createState() => _CreatePageState();
}

class _CreatePageState extends State<CreatePage> {
  TextEditingController title = TextEditingController();
  TextEditingController content = TextEditingController();

  Future<void> createPost() async {
    final username =
        Provider.of<UsernameProvider>(context, listen: false).username;

    final url = Uri.parse("http://YOUR_API/create");

    final body = jsonEncode({
      "username": username,
      "title": title.text,
      "content": content.text,
    });

    await http.post(
      url,
      body: body,
      headers: {"Content-Type": "application/json"},
    );

    title.clear();
    content.clear();

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Post created!")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.amber[700],
        title: Text("Create Post", style: TextStyle(color: Colors.black)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: title,
              decoration: InputDecoration(
                labelText: "Title",
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: TextField(
                controller: content,
                maxLines: null,
                expands: true,
                decoration: InputDecoration(
                  labelText: "Content",
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber[600],
                minimumSize: Size(double.infinity, 50),
              ),
              onPressed: createPost,
              child: Text("Create Post", style: TextStyle(color: Colors.black)),
            )
          ],
        ),
      ),
      bottomNavigationBar: bottomNav(context, 1),
    );
  }
}
