import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../username_provider.dart';
import 'create_post_page.dart';

class UsernamePage extends StatefulWidget {
  const UsernamePage({super.key});

  @override
  State<UsernamePage> createState() => _UsernamePageState();
}

class _UsernamePageState extends State<UsernamePage> {
  final TextEditingController usernameController = TextEditingController();
  String? errorText;

  void validateUsername() {
    final name = usernameController.text.trim();

    setState(() {
      if (name.length < 5) {
        errorText = "Username must be at least 5 characters.";
      } else {
        errorText = null;

        // ScaffoldMessenger.of(context).showSnackBar(
        //   const SnackBar(
        //     content: Text("Username accepted"),
        //     backgroundColor: Color(0xFFFFD700),
        //     behavior: SnackBarBehavior.floating,
        //   ),
        // );
        // Provider.of<UsernameProvider>(context, listen: false)
        //             .setUsername(usernameController.text.trim());

                
      }
    });

    if (name.length < 5) {

    }else{
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Username accepted"),
            backgroundColor: Color(0xFFFFD700),
            behavior: SnackBarBehavior.floating,
          ),
        );
        Provider.of<UsernameProvider>(context, listen: false)
                    .setUsername(usernameController.text.trim());

        // Navigate after a tiny delay (to prevent overlay build conflict)
      // Future.delayed(const Duration(milliseconds: 200), () {
      //   Navigator.pushReplacement(
      //     context,
      //     MaterialPageRoute(builder: (_) => CreatePostPage()),
      //   );
      // });
      // 🔥 Move to Create Post tab automatically
      Provider.of<UsernameProvider>(context, listen: false)
          .setPage(1);
    }
  }


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: const Color(0xFFE6E6E6),
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2E2E2E), Color(0xFF4A4A4A)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: const Center(
                child: Text(
                  "Create Username",
                  style: TextStyle(
                    color: Color(0xFFFFD700),
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const Spacer(), // Push everything down

            // Input box near bottom
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  TextField(
                    controller: usernameController,
                    decoration: InputDecoration(
                      labelText: "Username",
                      errorText: errorText,
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Note: Username must be unique.",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 20),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFD700),
                      foregroundColor: Colors.black,
                      minimumSize: const Size(double.infinity, 52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: validateUsername,
                    child: const Text("Continue"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
