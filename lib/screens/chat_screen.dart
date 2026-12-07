import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/common.dart';
import 'action_screens.dart';

class ChatScreen extends StatefulWidget {
  final String name;
  const ChatScreen({super.key, required this.name});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();
  final messages = <(String, bool)>[
    ('Shalom! How was your day?', false),
    ('Shalom! It was great, thank you! How was yours?', true),
    ('Wonderful! Spent time in prayer and reading.', false),
    ('That is amazing! What are you reading right now?', true),
    ('I am in Psalms right now. It has been so encouraging.', false),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
            title: Row(children: [
              const PhotoAvatar(image: BaeDatesApp.sarahImage, radius: 18),
              const SizedBox(width: 10),
              Text(widget.name)
            ]),
            actions: [
              IconButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => CallScreen(name: widget.name)),
                ),
                icon: const Icon(Icons.call_outlined),
              ),
              const SizedBox(width: 8),
            ]),
        body: Column(children: [
          Expanded(
              child: ListView.builder(
            padding: const EdgeInsets.all(14),
            itemCount: messages.length,
            itemBuilder: (_, i) => Align(
              alignment:
                  messages[i].$2 ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 6),
                padding: const EdgeInsets.all(13),
                constraints: const BoxConstraints(maxWidth: 280),
                decoration: BoxDecoration(
                  color: messages[i].$2
                      ? BaeDatesApp.burgundy
                      : BaeDatesApp.ivory,
                  borderRadius: BorderRadius.circular(8),
                  border: messages[i].$2
                      ? null
                      : Border.all(color: BaeDatesApp.border),
                ),
                child: Text(messages[i].$1,
                    style: TextStyle(
                        color:
                            messages[i].$2 ? Colors.white : BaeDatesApp.ink)),
              ),
            ),
          )),
          SafeArea(
              child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(children: [
              Expanded(
                  child: TextField(
                      controller: controller,
                      decoration: const InputDecoration(
                          hintText: 'Type a message...'))),
              IconButton(
                  onPressed: () {
                    if (controller.text.trim().isNotEmpty) {
                      setState(() {
                        messages.add((controller.text.trim(), true));
                        controller.clear();
                      });
                    }
                  },
                  icon: const Icon(Icons.send)),
            ]),
          )),
        ]),
      );
}
