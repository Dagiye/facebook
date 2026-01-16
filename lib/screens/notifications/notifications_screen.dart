import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
         actions: [
          IconButton(icon: const Icon(Icons.search, color: Colors.black), onPressed: () {}),
        ],
      ),
      body: ListView.separated(
        itemCount: 10,
        separatorBuilder: (ctx, i) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final isUnread = index < 3;
          return Container(
             color: isUnread ? Colors.blue.withOpacity(0.1) : Colors.white,
             child: ListTile(
              leading: Stack(
                children: [
                   CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.grey[300],
                       backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=${index+50}'),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(color: Color(0xFF1877F2), shape: BoxShape.circle),
                      child: const Icon(Icons.thumb_up, color: Colors.white, size: 12),
                    ),
                  )
                ],
              ),
              title: RichText(
                text: TextSpan(
                  style: const TextStyle(color: Colors.black, fontSize: 16),
                  children: [
                    TextSpan(text: "User $index ", style: const TextStyle(fontWeight: FontWeight.bold)),
                    const TextSpan(text: "liked your post."),
                  ],
                ),
              ),
              subtitle: Text("${index + 1}h ago"),
              trailing: const Icon(Icons.more_horiz),
             ),
          );
        },
      ),
    );
  }
}
