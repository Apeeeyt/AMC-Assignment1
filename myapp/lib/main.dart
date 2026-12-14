import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ChatPage(),
    );
  }
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController controller = TextEditingController();

  // CHAT BOX IS CLOSED BY DEFAULT
  bool isChatOpen = false;

  final List<Map<String, dynamic>> messages = [
    {'text': 'Hello! Welcome to Faith’s Support.', 'isMe': false},
    {'text': 'How can we help you today?', 'isMe': true},
  ];

  // SEND MESSAGE
  void sendMessage() {
    if (controller.text.trim().isEmpty) return;

    setState(() {
      messages.add({
        'text': controller.text.trim(),
        'isMe': true,
      });

      controller.clear();
    });
  }

  // SIGN OUT
  void signOut() {
    Navigator.pop(context);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('You have signed out.'),
                ),
              );
            },
            child: const Text(
              'Sign Out',
              style: TextStyle(color: Colors.brown),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9F8),

      // APP BAR
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF9F8),
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.brown),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        title: const Text(
          "FAITH'S SUPPORT",
          style: TextStyle(
            color: Colors.brown,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.account_circle_outlined,
              color: Colors.brown,
            ),
            onPressed: () {},
          ),
        ],
      ),

      // BURGER MENU
      drawer: Drawer(
        backgroundColor: const Color(0xFFFFF9F8),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color(0xFF795548),
              ),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  "FAITH'S SUPPORT",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(
                Icons.logout,
                color: Colors.brown,
              ),
              title: const Text('Sign Out'),
              onTap: signOut,
            ),
          ],
        ),
      ),

      // MAIN BODY
      body: Stack(
        children: [
          // CHAT BOX
          if (isChatOpen)
            Positioned(
              left: 20,
              right: 20,
              bottom: 15,
              top: 10,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFCEBEC),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: const Color(0xFFF0D5D5),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.10),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    // CHAT HEADER
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Chat',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.brown,
                          ),
                        ),

                        // CLOSE BUTTON
                        IconButton(
                          icon: const Icon(Icons.close),
                          color: Colors.brown,
                          onPressed: () {
                            setState(() {
                              isChatOpen = false;
                            });
                          },
                        ),
                      ],
                    ),

                    const Divider(),

                    // CHAT MESSAGES
                    Expanded(
                      child: ListView.builder(
                        itemCount: messages.length,
                        itemBuilder: (context, index) {
                          final message = messages[index];
                          final isMe = message['isMe'] as bool;

                          return Align(
                            alignment: isMe
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            child: Container(
                              margin: const EdgeInsets.symmetric(
                                vertical: 6,
                              ),
                              padding: const EdgeInsets.all(12),
                              constraints: const BoxConstraints(
                                maxWidth: 230,
                              ),
                              decoration: BoxDecoration(
                                color: isMe
                                    ? const Color(0xFF795548)
                                    : const Color(0xFFFFDADA),
                                borderRadius:
                                    BorderRadius.circular(10),
                              ),
                              child: Text(
                                message['text'],
                                style: TextStyle(
                                  color: isMe
                                      ? Colors.white
                                      : Colors.brown,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    // MESSAGE INPUT
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: controller,
                            onSubmitted: (_) => sendMessage(),
                            decoration: InputDecoration(
                              hintText: 'Type a message...',
                              contentPadding:
                                  const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(20),
                              ),
                            ),
                          ),
                        ),

                        IconButton(
                          onPressed: sendMessage,
                          icon: const Icon(Icons.send),
                          color: Colors.brown,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),

      // FLOATING CHAT BUTTON
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFCEBEC),
        foregroundColor: Colors.brown,

        // OPEN AND CLOSE CHAT
        onPressed: () {
          setState(() {
            isChatOpen = !isChatOpen;
          });
        },

        child: Icon(
          isChatOpen ? Icons.close : Icons.chat,
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
