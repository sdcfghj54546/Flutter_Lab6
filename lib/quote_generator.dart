import 'package:flutter/material.dart';

import 'dart:math';

import 'quote_card.dart';

class QuoteGenerator extends StatefulWidget {
  const QuoteGenerator({super.key});

  @override
  State<QuoteGenerator> createState() =>
      _QuoteGeneratorState();
}

class _QuoteGeneratorState
    extends State<QuoteGenerator> {
  final List<Map<String, String>> _quotes = [
    {
      'text': 'Люди пешки, биг боб орешки.',
      'author': 'Жак Фреско',
      'image': 'assets/images/image1.jpg',
    },
    {
      'text': 'Дают бери, не дают отбереберебарабараберебере.',
      'author': 'Стив Джобс',
      'image': 'assets/images/image2.jpg',
    },
    {
      'text': 'Шкаф не тумба, тимон не пумба.',
      'author': 'Пабло Пикассо',
      'image': 'assets/images/image3.jpg',
    },
  ];

  int _currentIndex = 0;

  void _generateRandomQuote() {
    setState(() {
      int newIndex = Random().nextInt(
        _quotes.length,
      );
      while (newIndex == _currentIndex &&
          _quotes.length > 1) {
        newIndex = Random().nextInt(
          _quotes.length,
        );
      }
      _currentIndex = newIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        QuoteCard(
          quote: _quotes[_currentIndex]['text']!,
          author:
              _quotes[_currentIndex]['author']!,
          imagePath:
              _quotes[_currentIndex]['image']!,
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: _generateRandomQuote,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              horizontal: 30,
              vertical: 15,
            ),
            backgroundColor: Colors.black,
            foregroundColor:
                Colors.deepPurpleAccent,
          ),
          child: const Text(
            'Новая цитата',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
