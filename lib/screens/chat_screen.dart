import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  final String chatRoomId;
  final String recipientName;
  final String recipientId;
  const ChatScreen({
    super.key,
    required this.chatRoomId,
    required this.recipientName,
    required this.recipientId,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _msgController = TextEditingController();
  final _dbRef = FirebaseDatabase.instance.ref();

  void sendMessage() {
    final msg = _msgController.text.trim();
    if (msg.isEmpty) {
      return;
    }
    final msgRef = _dbRef.child('messages/${widget.chatRoomId}').push();
    msgRef.set({
      'senderId': FirebaseAuth.instance.currentUser!.uid,
      'message': msg,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    });
    _msgController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Chat with ${widget.recipientName}")),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder(
              stream:
                  _dbRef
                      .child('messages/${widget.chatRoomId}')
                      .orderByChild('timestamp')
                      .onValue,
              builder: (context, snapshot) {
                if (!snapshot.hasData ||
                    snapshot.data?.snapshot.value == null) {
                  return const Center(child: Text("No messages"));
                }

                final data = Map<String, dynamic>.from(
                  snapshot.data!.snapshot.value as Map,
                );

                final messages =
                    data.entries.map((entry) {
                      final value = Map<String, dynamic>.from(entry.value);
                      return {
                        'text': value['message'],
                        'senderId': value['senderId'],
                        'timestamp': value['timestamp'] ?? 0,
                      };
                    }).toList();

                messages.sort((a, b) {
                  return (a['timestamp'] ?? 0).compareTo(b['timestamp'] ?? 0);
                });

                return ListView(
                  padding: const EdgeInsets.all(12),
                  children:
                      messages.map((msg) {
                        final isMe =
                            msg['senderId'] ==
                            FirebaseAuth.instance.currentUser!.uid;
                        return Align(
                          alignment:
                              isMe
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: isMe ? Colors.blue : Colors.grey,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(msg['text']),
                          ),
                        );
                      }).toList(),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _msgController,
                    decoration: const InputDecoration(
                      hintText: "Type your message here",
                      filled: true,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
