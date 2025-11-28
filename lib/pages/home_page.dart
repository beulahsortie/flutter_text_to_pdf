// import 'package:flutter/material.dart';
// import '../services/api_service.dart';
// import '../utils/pdf_generator.dart';

// class HomePage extends StatefulWidget {
//   @override
//   _HomePageState createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   List<dynamic> posts = [];
//   bool isLoading = false;
//   bool isFetching = true;

//   final titleController = TextEditingController();
//   final contentController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     fetchPosts();
//   }

//   // Fetch posts
//   Future<void> fetchPosts() async {
//     setState(() => isFetching = true);
//     try {
//       final fetchedPosts = await ApiService.getPosts();
//       setState(() {
//         posts = fetchedPosts;
//         isFetching = false;
//       });
//     } catch (e) {
//       setState(() => isFetching = false);
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("Failed to load posts: $e")));
//     }
//   }

//   // Create post
//   Future<void> createPost() async {
//     if (titleController.text.isEmpty || contentController.text.isEmpty) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(const SnackBar(content: Text("Fields cannot be empty")));
//       return;
//     }

//     setState(() => isLoading = true);

//     final success = await ApiService.createPost(
//       titleController.text,
//       contentController.text,
//     );

//     setState(() => isLoading = false);

//     if (success) {
//       titleController.clear();
//       contentController.clear();
//       await fetchPosts();

//       ScaffoldMessenger.of(context)
//           .showSnackBar(const SnackBar(content: Text("Post created!")));
//     } else {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(const SnackBar(content: Text("Failed to create post")));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Blog App"),
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: Column(
//         children: [
//           const SizedBox(height: 20),

//           // Horizontal sliding list
//           SizedBox(
//             height: 180,
//             child: isFetching
//                 ? const Center(child: CircularProgressIndicator())
//                 : posts.isEmpty
//                     ? const Center(child: Text("No posts found"))
//                     : ListView.builder(
//                         scrollDirection: Axis.horizontal,
//                         itemCount: posts.length,
//                         itemBuilder: (context, index) {
//                           final post = posts[index];

//                           return Container(
//                             width: 260,
//                             margin: const EdgeInsets.symmetric(horizontal: 10),
//                             child: Card(
//                               color: Colors.blue.shade50,
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               child: Padding(
//                                 padding: const EdgeInsets.all(15),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       post['title'] ?? "No Title",
//                                       style: const TextStyle(
//                                         fontSize: 18,
//                                         fontWeight: FontWeight.bold,
//                                         color: Colors.blueAccent,
//                                       ),
//                                     ),
//                                     const SizedBox(height: 8),
//                                     Text(
//                                       post['content'] ?? "No Content",
//                                       maxLines: 3,
//                                       overflow: TextOverflow.ellipsis,
//                                     ),

//                                     const Spacer(),

//                                     // 📄 Print Button
//                                     Align(
//                                       alignment: Alignment.bottomRight,
//                                       child: IconButton(
//                                         icon: const Icon(Icons.picture_as_pdf,
//                                             color: Colors.blueAccent),
//                                         onPressed: () {
//                                           PdfGenerator.generatePostPdf(
//                                             post['title'] ?? "",
//                                             post['content'] ?? "",
//                                           );
//                                         },
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//           ),

//           const SizedBox(height: 20),

//           // Input fields
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: TextField(
//               controller: titleController,
//               decoration: const InputDecoration(
//                 labelText: "Post Title",
//                 border: OutlineInputBorder(),
//               ),
//             ),
//           ),
//           const SizedBox(height: 10),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: TextField(
//               controller: contentController,
//               maxLines: 3,
//               decoration: const InputDecoration(
//                 labelText: "Post Content",
//                 border: OutlineInputBorder(),
//               ),
//             ),
//           ),
//           const SizedBox(height: 10),

//           ElevatedButton(
//             onPressed: isLoading ? null : createPost,
//             child: isLoading
//                 ? const SizedBox(
//                     height: 20,
//                     width: 20,
//                     child: CircularProgressIndicator(strokeWidth: 2),
//                   )
//                 : const Text("Create Post"),
//           ),
//         ],
//       ),
//     );
//   }
// }
