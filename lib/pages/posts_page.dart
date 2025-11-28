import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:provider/provider.dart';
import '../username_provider.dart';
import '../services/api_service.dart';
import '../utils/pdf_generator.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class PostsPage extends StatefulWidget {
  const PostsPage({super.key});

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  List posts = [];
  

  @override
  void initState()  {
    super.initState();
    
    loadPosts();
  }


  
  Future<void> loadPosts() async {
    final username = Provider.of<UsernameProvider>(context, listen: false).username;
    final String baseUrl = dotenv.env['BASE_URL']!;
    final url = Uri.parse("$baseUrl/posts?username=$username");
    
    try {
      final response = await http.get(url);
      //print("Status: ${response.statusCode}");
      //print("Body: ${response.body}");
      final data = jsonDecode(response.body);
      
      setState(() => posts = data.toList());
    } 
    catch (e) {
      print("Flutter ERROR: $e");
    }
  }
  



  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: RefreshIndicator(
        color: const Color(0xFFE6E6E6),
        onRefresh: () async => loadPosts(),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: posts.length,
          itemBuilder: (_, i) {
            final p = posts[i];

            return Card(
              elevation: 5,
              shadowColor: const Color(0xFFFFD700),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFFAF7E6),
                      Color(0xFFFFF3C4),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p["title"],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2E2E2E),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            p["content"],
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.black87),
                          ),
                        ],
                      ),
                    ),

                    IconButton(
                      icon: const Icon(Icons.print, color: Color(0xFF2E2E2E)),
                      onPressed: () {
                        PdfGenerator.generatePostPdf(
                              p['title'],
                              p['content'],
                            );
                      },
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

