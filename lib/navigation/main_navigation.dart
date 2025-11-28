// import 'package:flutter/material.dart';
// import '../pages/home_page.dart';
// import '../pages/posts_page.dart';
// import '../pages/profile_page.dart';
// import '../pages/settings_page.dart';

// class MainNavigation extends StatefulWidget {
//   @override
//   _MainNavigationState createState() => _MainNavigationState();
// }

// class _MainNavigationState extends State<MainNavigation> {
//   int currentIndex = 0;

//   final pages = [
//     HomePage(),
//     PostsPage(),
//     ProfilePage(),
//     SettingsPage(),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: IndexedStack(
//         index: currentIndex,
//         children: pages,
//       ),

//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: currentIndex,
//         selectedItemColor: Colors.blueAccent,
//         unselectedItemColor: Colors.grey,
//         onTap: (i) {
//           setState(() => currentIndex = i);
//         },
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
//           BottomNavigationBarItem(icon: Icon(Icons.list), label: "Posts"),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
//           BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
//         ],
//       ),
//     );
//   }
// }
