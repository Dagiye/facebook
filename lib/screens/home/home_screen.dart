import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/post_model.dart';
import '../../services/auth_service.dart';
import '../../widgets/post_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy Data
    final List<PostModel> posts = [
      PostModel(
        id: '1',
        userId: 'u1',
        userName: 'Mark Zuckerberg',
        userAvatar: 'https://upload.wikimedia.org/wikipedia/commons/1/18/Mark_Zuckerberg_F8_2019_Keynote_%2832830578717%29_%28cropped%29.jpg',
        content: 'Building the future of connection! 🚀',
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
        likes: 1200,
        comments: 45,
      ),
      PostModel(
        id: '2',
        userId: 'u2',
        userName: 'Flutter Dev',
        userAvatar: 'https://storage.googleapis.com/cms-storage-bucket/0dbfcc7a59cd1cf16282.png',
        content: 'Flutter 3.19 is out now! Check out the new features.',
        imageUrl: 'https://storage.googleapis.com/cms-storage-bucket/780e0e64d323ad2c9aa3.png',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        likes: 543,
        comments: 89,
      ),
       PostModel(
        id: '3',
        userId: 'u3',
        userName: 'Traveler',
        userAvatar: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=687&q=80',
        content: 'Beautiful sunset in Bali.',
        imageUrl: 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1038&q=80',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        likes: 89,
        comments: 12,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.grey[200], // Facebook background color
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.white,
            title: const Text(
              'facebook',
              style: TextStyle(
                color: Color(0xFF1877F2),
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: -1.2,
              ),
            ),
            floating: true,
            actions: [
               IconButton(
                icon: const Icon(Icons.search, color: Colors.black),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.message, color: Colors.black),
                onPressed: () {},
              ),
              IconButton(
                 icon: const Icon(Icons.logout, color: Colors.black),
                 onPressed: () => Provider.of<AuthService>(context, listen: false).signOut(),
              ),
            ],
          ),
          
          // Write Post Area
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: Colors.grey,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[300]!),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Text("What's on your mind?", style: TextStyle(color: Colors.black54)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.photo_library, color: Colors.green),
                ],
              ),
            ),
          ),

          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return PostCard(post: posts[index]);
              },
              childCount: posts.length,
            ),
          ),
        ],
      ),
    );
  }
}
