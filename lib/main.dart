import 'package:flutter/material.dart';
import 'username_provider.dart';
import 'package:provider/provider.dart';
import 'pages/username_page.dart';
import 'pages/create_post_page.dart';
import 'pages/posts_page.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

//void main() => runApp(const MyApp());



void main() async {
  await dotenv.load(fileName: "assets/.env");
  runApp(
    ChangeNotifierProvider(
      create: (_) => UsernameProvider(),
      child: MyApp(),
    ),
  );
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // 🌟 GOLD + GREY THEME
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF2F2F2),

        primaryColor: const Color(0xFFFFD700),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFD700),
          primary: const Color(0xFFFFD700),
          secondary: const Color(0xFF2E2E2E),
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2E2E2E),
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Color(0xFFFFD700),
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Color(0xFFFFD700)),
        ),

        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFF2E2E2E),
          selectedItemColor: Color(0xFFFFD700),
          unselectedItemColor: Colors.white70,
        ),
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int currentIndex = 0;

  final pages = const [
    UsernamePage(),
    CreatePostPage(),
    PostsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    currentIndex=context.watch<UsernameProvider>().currentPage;
    return Scaffold(
      body: pages[currentIndex],
      backgroundColor: const Color(0xFFE6E6E6),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        //onTap: (i) => setState(() => currentIndex = i),
         onTap: (i) =>
            context.read<UsernameProvider>().setPage(i), // 🔥 Update tab
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "User"),
          BottomNavigationBarItem(icon: Icon(Icons.create), label: "Create"),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: "Posts"),
        ],
      ),
    );
  }
}
