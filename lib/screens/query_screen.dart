// import 'package:flutter/material.dart';
// import '../theme.dart';

// class QueryScreen extends StatelessWidget {
//   const QueryScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Ask Query")),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView(
//               padding: EdgeInsets.all(16),
//               children: [
//                 _chatBubble("How to increase chili yield?", true),
//                 _chatBubble("Use drip irrigation & organic fertilizer.", false),
//               ],
//             ),
//           ),
//           Row(
//             children: [
//               IconButton(
//                 icon: Icon(Icons.mic, color: AppTheme.accentOrange),
//                 onPressed: () {},
//               ),
//               IconButton(
//                 icon: Icon(Icons.image, color: AppTheme.primaryGreen),
//                 onPressed: () {},
//               ),
//               Expanded(
//                 child: TextField(
//                   decoration: InputDecoration(
//                     hintText: "Type your question...",
//                     border: OutlineInputBorder(),
//                   ),
//                 ),
//               ),
//               IconButton(
//                 icon: Icon(Icons.send, color: AppTheme.accentOrange),
//                 onPressed: () {},
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _chatBubble(String text, bool isUser) {
//     return Align(
//       alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
//       child: Container(
//         margin: EdgeInsets.symmetric(vertical: 4),
//         padding: EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           color: isUser ? AppTheme.accentOrange.withOpacity(0.9) : Colors.grey.shade200,
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Text(text, style: TextStyle(color: isUser ? Colors.white : Colors.black)),
//       ),
//     );
//   }
// }

import 'package:farmer_advisory_app/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../theme.dart';

class QueryScreen extends StatefulWidget {
  const QueryScreen({super.key});

  @override
  State<QueryScreen> createState() => _QueryScreenState();
}

class _QueryScreenState extends State<QueryScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, dynamic>> _messages = []; // {"text": "...", "isUser": true/false}
  bool _isLoading = false;

  void _sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add({"text": text, "isUser": true});
      _controller.clear();
      _isLoading = true;
    });

    try {
      final reply = await ApiService.sendQuery(text);
      setState(() {
        _messages.add({"text": reply, "isUser": false});
      });
    } catch (e) {
      setState(() {
        _messages.add({"text": "⚠️ Error: $e", "isUser": false});
      });
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ask Query")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return _chatBubble(msg["text"], msg["isUser"]);
              },
            ),
          ),
          if (_isLoading) const LinearProgressIndicator(),
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.mic, color: AppTheme.accentOrange),
                onPressed: () {},
              ),
              IconButton(
                icon: Icon(Icons.image, color: AppTheme.primaryGreen),
                onPressed: () {},
              ),
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    hintText: "Type your question...",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              IconButton(
                icon: Icon(Icons.send, color: AppTheme.accentOrange),
                onPressed: _sendMessage,
              ),
            ],
          ),
        ],
      ),
    );
  }

  

Widget _chatBubble(String text, bool isUser) {
  return Align(
    alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
    child: Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isUser
            ? AppTheme.accentOrange.withOpacity(0.9)
            : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.8),
      child: isUser
          ? Text(
              text,
              style: const TextStyle(color: Colors.white),
            )
          : MarkdownBody(
              data: text,
              styleSheet: MarkdownStyleSheet(
                p: const TextStyle(color: Colors.black),
                code: TextStyle(
                  backgroundColor: Colors.grey.shade300,
                  fontFamily: 'monospace',
                ),
                listBullet: const TextStyle(color: Colors.black),
              ),
            ),
    ),
  );
}

}
