import 'package:flutter/material.dart';

class FriendsScreen extends StatelessWidget {
  const FriendsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Friends', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(icon: const Icon(Icons.search, color: Colors.black), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
              child: Row(
                children: [
                   ElevatedButton(
                     onPressed: (){}, 
                     style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[300], foregroundColor: Colors.black, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
                     child: const Text("Suggestions"),
                   ),
                   const SizedBox(width: 8),
                   ElevatedButton(
                     onPressed: (){}, 
                     style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[300], foregroundColor: Colors.black, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
                     child: const Text("Your Friends"),
                   ),
                ],
              ),
            ),
            
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Text("Friend Requests", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Spacer(),
                  Text("See all", style: TextStyle(color: Color(0xFF1877F2))),
                ],
              ),
            ),

            // Dummy Requests
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 3,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.grey[300],
                    backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=$index'),
                  ),
                  title: Text("User Request $index", style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: const Text("3 mutual friends"),
                  trailing: SizedBox(
                    width: 140,
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF1877F2),
                              padding: EdgeInsets.zero,
                            ),
                            child: const Text("Confirm"),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey[300],
                              foregroundColor: Colors.black,
                              padding: EdgeInsets.zero,
                            ),
                            child: const Text("Delete"),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const Divider(),

            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text("People You May Know", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
            
             ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.grey[300],
                    backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=${index + 10}'),
                  ),
                  title: Text("Suggestion $index", style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: const Text("1 mutual friend"),
                  trailing: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1877F2), foregroundColor: Colors.white),
                    child: const Text("Add Friend"),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
