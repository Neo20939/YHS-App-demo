import 'dart:async';
import 'package:flutter/material.dart';

const Color bodyColor = Color(0xFFB76E79); // #b76e79 (consistent app color)

class ChatMessage {
  final String text;
  final bool fromUser;
  ChatMessage({required this.text, required this.fromUser});
}

class AiChatBotScreen extends StatefulWidget {
  const AiChatBotScreen({Key? key}) : super(key: key);

  @override
  State<AiChatBotScreen> createState() => _AiChatBotScreenState();
}

class _AiChatBotScreenState extends State<AiChatBotScreen> {
  final List<ChatMessage> _messages = [
    ChatMessage(
        text:
            'Hello! I am the Yeshua School assistant. Ask me about admissions, events, or staff.',
        fromUser: false),
  ];

  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _sending = false;

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty || _sending) return;

    setState(() {
      _messages.add(ChatMessage(text: text, fromUser: true));
      _controller.clear();
      _sending = true;
    });
    _scrollToBottom();

    // Simulated AI response delay — replace this with real API call
    final aiResponse = await _getAiResponse(text);

    setState(() {
      _messages.add(ChatMessage(text: aiResponse, fromUser: false));
      _sending = false;
    });
    _scrollToBottom();
  }

  Future<String> _getAiResponse(String prompt) async {
    // TODO: integrate with real AI service (OpenAI / Azure / your backend)
    // Example: send `prompt` to your server and return the reply string.
    await Future.delayed(const Duration(milliseconds: 900)); // simulate latency

    // Simple rule-based fallback examples for local demo
    final lower = prompt.toLowerCase();
    if (lower.contains('admission')) {
      return 'Admissions open year-round. Visit the Admissions page or call +123 456 7890 for details.';
    } else if (lower.contains('anniversary') || lower.contains('valedictory')) {
      return 'Our 20th Anniversary and 15th Valedictory Service details are posted in News & Updates. Would you like the event date?';
    } else if (lower.contains('staff') || lower.contains('teacher')) {
      return 'You can view the staff list under About → Our Staff. Do you want a contact for a specific teacher?';
    }

    return 'Thanks for asking! I don\'t have that exact info right now — you can check the News, About or Contact pages, or ask me something else.';
  }

  void _scrollToBottom() {
    // small delay to allow the list to update then scroll
    Timer(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Widget _buildMessageBubble(ChatMessage msg) {
    final alignment =
        msg.fromUser ? Alignment.centerRight : Alignment.centerLeft;
    final bg = msg.fromUser
        ? Colors.white.withOpacity(0.9)
        : Colors.white.withOpacity(0.14);
    final textColor = msg.fromUser ? Colors.black87 : Colors.white;
    final radius = BorderRadius.only(
      topLeft: const Radius.circular(12),
      topRight: const Radius.circular(12),
      bottomLeft:
          msg.fromUser ? const Radius.circular(12) : const Radius.circular(2),
      bottomRight:
          msg.fromUser ? const Radius.circular(2) : const Radius.circular(12),
    );

    return Align(
      alignment: alignment,
      child: Container(
        constraints:
            BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.76),
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: radius,
        ),
        child: Text(msg.text, style: TextStyle(color: textColor, fontSize: 15)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bodyColor,
      appBar: AppBar(
        backgroundColor: bodyColor,
        elevation: 0,
        title: const Text('Yeshua AI Assistant',
            style: TextStyle(color: Colors.white)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                color: Colors.transparent,
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  itemCount: _messages.length,
                  itemBuilder: (context, i) =>
                      _buildMessageBubble(_messages[i]),
                ),
              ),
            ),

            // Input area
            Container(
              color: Colors.transparent,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _controller,
                              style: const TextStyle(color: Colors.white),
                              decoration: const InputDecoration(
                                hintText:
                                    'Ask about admissions, events, staff...',
                                hintStyle: TextStyle(color: Colors.white70),
                                border: InputBorder.none,
                              ),
                              onSubmitted: (_) => _sendMessage(),
                            ),
                          ),
                          if (_sending)
                            const Padding(
                              padding: EdgeInsets.only(right: 8.0),
                              child: SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation(
                                          Colors.white))),
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(Icons.send, color: Color(0xFFB76E79)),
                      onPressed: _sending ? null : _sendMessage,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
