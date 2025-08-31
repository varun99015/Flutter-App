import 'package:flutter/material.dart';

class SpaceQuiz extends StatefulWidget {
  const SpaceQuiz({super.key});

  @override
  _SpaceQuizState createState() => _SpaceQuizState();
}

class _SpaceQuizState extends State<SpaceQuiz> {
  int _currentQuestion = 0;
  int _score = 0;
  bool _answered = false;
  int? _selectedIndex;

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'What is the largest planet in our solar system?',
      'options': ['Earth', 'Jupiter', 'Saturn', 'Neptune'],
      'correct': 1,
    },
    {
      'question': 'Which galaxy contains our solar system?',
      'options': ['Andromeda', 'Triangulum', 'Milky Way', 'Whirlpool'],
      'correct': 2,
    },
    {
      'question': 'What is the closest star to Earth?',
      'options': ['Proxima Centauri', 'Sirius', 'Alpha Centauri', 'The Sun'],
      'correct': 3,
    },
    {
      'question': 'Which planet is known as the Red Planet?',
      'options': ['Venus', 'Jupiter', 'Mars', 'Saturn'],
      'correct': 2,
    },
    {
      'question': 'What is a light-year?',
      'options': [
        'The time it takes light to travel around Earth',
        'The distance light travels in one year',
        'The amount of light the Sun produces in a year',
        'A measurement of brightness'
      ],
      'correct': 1,
    },
  ];

  void _answerQuestion(int selected) {
    setState(() {
      _answered = true;
      _selectedIndex = selected;

      if (selected == _questions[_currentQuestion]['correct']) {
        _score++;
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (_currentQuestion < _questions.length - 1) {
        setState(() {
          _currentQuestion++;
          _answered = false;
          _selectedIndex = null;
        });
      } else {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Quiz Complete!'),
            content: Text('Your score: $_score/${_questions.length}'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  setState(() {
                    _currentQuestion = 0;
                    _score = 0;
                    _answered = false;
                    _selectedIndex = null;
                  });
                },
                child: const Text('Try Again'),
              ),
            ],
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = _questions[_currentQuestion];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Space Quiz'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LinearProgressIndicator(
              value: (_currentQuestion + 1) / _questions.length,
            ),
            const SizedBox(height: 16),
            Text(
              'Question ${_currentQuestion + 1}/${_questions.length}',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            Text(
              question['question'],
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            ...List.generate(question['options'].length, (index) {
              final option = question['options'][index];
              final isCorrect = index == question['correct'];
              final isSelected = _answered && index == _selectedIndex;

              return Card(
                color: _answered
                    ? isCorrect
                    ? Colors.green.withOpacity(0.2)
                    : isSelected
                    ? Colors.red.withOpacity(0.2)
                    : null
                    : null,
                child: ListTile(
                  title: Text(option),
                  onTap: _answered ? null : () => _answerQuestion(index),
                ),
              );
            }),
            if (_answered)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  _selectedIndex == question['correct'] ? 'Correct!' : 'Incorrect!',
                  style: TextStyle(
                    color: _selectedIndex == question['correct'] ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}