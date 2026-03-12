
import 'package:flutter/material.dart';
import 'dart:ui';
import 'dart:math';

import 'package:random_quote_generator/widgets/custom_button.dart';
import 'package:random_quote_generator/widgets/glass_card.dart';

void main() => runApp(const AuraQuoteApp());

class AuraQuoteApp extends StatelessWidget {
  const AuraQuoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, fontFamily: 'Georgia'), // Using a classic font for quotes
      home: const QuoteScreen(),
    );
  }
}

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  final List<Map<String, String>> _quotes = [
    {"text": "The secret of getting ahead is getting started.", "author": "Mark Twain"},
    {"text": "Quality is not an act, it is a habit.", "author": "Aristotle"},
    {"text": "First, solve the problem. Then, write the code.", "author": "John Johnson"},
    {"text": "Stay hungry, stay foolish.", "author": "Steve Jobs"},
    {"text": "Talk is cheap. Show me the code.", "author": "Linus Torvalds"},
    {"text": "It always seems impossible until it's done.", "author": "Nelson Mandela"},
    {"text": "Don’t count the days, make the days count.", "author": "Muhammad Ali"},
    {"text": "Everything you’ve ever wanted is on the other side of fear.", "author": "George Addair"},
    {"text": "Simplicity is the soul of efficiency.", "author": "Austin Freeman"},
    {"text": "Make it work, make it right, make it fast.", "author": "Kent Beck"},
    {"text": "Design is how it works.", "author": "Steve Jobs"},
    {"text": "Do one thing every day that scares you.", "author": "Eleanor Roosevelt"},
    {"text": "The best way to predict the future is to invent it.", "author": "Alan Kay"},
    {"text": "Logic will get you from A to B. Imagination will take you everywhere.", "author": "Albert Einstein"},
    {"text": "Simplicity is the ultimate sophistication.", "author": "Leonardo da Vinci"},

  ];

  late Map<String, String> _currentQuote;

  @override
  void initState() {
    super.initState();
    _currentQuote = _quotes[0];
  }

  void _nextQuote() {
    setState(() {
      _currentQuote = _quotes[Random().nextInt(_quotes.length)];
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)], // Deep Midnight Gradient
              ),
            ),
          ),
          // 2. Content Layer
          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  children: [
                    const SizedBox(height: 40),
                    // App Title
                    const Text(
                      "A U R A",
                      style: TextStyle(
                        color: Colors.white60,
                        letterSpacing: 8,
                        fontSize: 14,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    const Spacer(),

                    GlassCard(
                      quote: _currentQuote['text']!,
                      author: _currentQuote['author']!,
                    ),
                    const Spacer(),
                    // Updated Button
                    CustomButton(onPressed: _nextQuote),
                    const SizedBox(height: 60),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}



