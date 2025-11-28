import 'package:flutter/material.dart';
import 'username_page.dart';
import 'create_page.dart';
import 'posts_page.dart';

Widget bottomNav(BuildContext context, int index) {
  return BottomNavigationBar(
    backgroundColor: Colors.grey[300],
    selectedItemColor: Colors.amber[800],
    unselectedItemColor: Colors.black54,
    currentIndex: index,
    onTap: (i) {
      if (i == index) return;

      if (i == 0)
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (_) => UsernamePage()));
      if (i == 1)
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (_) => CreatePage()));
      if (i == 2)
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (_) => PostsPage()));
    },
    items: [
      BottomNavigationBarItem(icon: Icon(Icons.person), label: "User"),
      BottomNavigationBarItem(icon: Icon(Icons.create), label: "Create"),
      BottomNavigationBarItem(icon: Icon(Icons.list), label: "Posts"),
    ],
  );
}
