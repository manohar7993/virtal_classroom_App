// screens/chat_list_screen.dart
import 'package:flutter/material.dart';
import 'package:virtual_classroom_app/screens/chat_details_screen.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  final List<Map<String, dynamic>> chats = const [
    {
      'name': 'Prof. Smith',
      'lastMsg': 'See you in class!',
      'time': '10:30 AM',
      'unread': 2,
      'isGroup': false
    },
    {
      'name': 'Math Study Group',
      'lastMsg': 'Assignment due tomorrow',
      'time': 'Yesterday',
      'unread': 5,
      'isGroup': true
    },
    {
      'name': 'Emma Wilson',
      'lastMsg': 'Got the notes?',
      'time': 'Mon',
      'unread': 0,
      'isGroup': false
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8),
      itemCount: chats.length,
      itemBuilder: (ctx, i) => _buildChatTile(context, chats[i]),
    );
  }

  Widget _buildChatTile(BuildContext context, Map<String, dynamic> chat) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor:
            chat['isGroup'] ? Colors.orange[100] : Colors.indigo[100],
        child: Icon(chat['isGroup'] ? Icons.group : Icons.person,
            color: chat['isGroup'] ? Colors.orange : Colors.indigo),
      ),
      title: Text(chat['name'],
          style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle:
          Text(chat['lastMsg'], maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(chat['time'],
              style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          if (chat['unread'] > 0)
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                  shape: BoxShape.circle, color: Colors.red),
              child: Text('${chat['unread']}',
                  style: const TextStyle(color: Colors.white, fontSize: 10)),
            ),
        ],
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ChatDetailScreen(
                chatName: chat['name'], isGroup: chat['isGroup']),
          ),
        );
      },
    );
  }
}
