import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage(
      {required this.text, required this.isUser, required this.timestamp});
}

class ChatbotController extends GetxController {
  final TextEditingController textController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  // Observable list of messages
  var messages = <ChatMessage>[].obs;
  var isLoading = false.obs;

  // Groq API Configuration
  final String _apiKey = dotenv.env['GROQ_API_KEY'] ?? "";
  final String _apiUrl = "https://api.groq.com/openai/v1/chat/completions";

  // Conversation history for context
  List<Map<String, String>> _conversationHistory = [];

  @override
  void onInit() {
    super.onInit();
    // System instruction for the AI
    _conversationHistory.add({
      "role": "system",
      "content": "You are a highly professional, empathetic, and knowledgeable Medical Health Assistant. "
          "Your goal is to provide accurate general health information, guide patients on booking appointments, "
          "and assist with app navigation. "
          "ALWAYS clarify that you are an AI and not a substitute for a real doctor. "
          "If a symptom sounds serious, advise them to see a doctor immediately. "
          "Keep responses concise, friendly, and structured."
    });

    messages.add(ChatMessage(
        text: "Hello! I am your AI Health Assistant. How can I help you today?",
        isUser: false,
        timestamp: DateTime.now()));
  }

  void sendMessage() async {
    String text = textController.text.trim();
    if (text.isEmpty) return;

    // Add user message to UI
    messages
        .add(ChatMessage(text: text, isUser: true, timestamp: DateTime.now()));
    textController.clear();
    _scrollToBottom();

    // Add user message to history
    _conversationHistory.add({"role": "user", "content": text});

    isLoading.value = true;

    try {
      final response = await http.post(
        Uri.parse(_apiUrl),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $_apiKey",
        },
        body: jsonEncode({
          "model": "llama-3.3-70b-versatile", // Updated to new supported model
          "messages": _conversationHistory,
          "temperature": 0.7,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        String botReply = data['choices'][0]['message']['content'];

        // Add bot message to UI
        messages.add(ChatMessage(
            text: botReply, isUser: false, timestamp: DateTime.now()));

        // Add bot message to history
        _conversationHistory.add({"role": "assistant", "content": botReply});
      } else {
        print("Groq API Error: ${response.statusCode} - ${response.body}");
        messages.add(ChatMessage(
            text:
                "I'm sorry, I'm having trouble connecting to the server. Please try again later.",
            isUser: false,
            timestamp: DateTime.now()));
      }
    } catch (e) {
      print("Network Error: $e");
      messages.add(ChatMessage(
          text: "Network error. Please check your internet connection.",
          isUser: false,
          timestamp: DateTime.now()));
    } finally {
      isLoading.value = false;
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 300), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }
}
