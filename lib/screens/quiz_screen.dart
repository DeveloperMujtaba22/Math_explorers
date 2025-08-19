import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuizScreen extends StatefulWidget {
  final String ageGroup;
  final String difficulty;
  const QuizScreen({super.key, required this.ageGroup, required this.difficulty});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final _controller = TextEditingController();
  late int _operand1;
  late int _operand2;
  late String _operator;
  int _score = 0;
  int _questionCount = 0;
  static const int _maxQuestions = 10;
  bool _isCorrect = false;
  bool _showFeedback = false;

  @override
  void initState() {
    super.initState();
    _loadScore();
    _generateQuestion();
  }

  Future<void> _loadScore() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _score = prefs.getInt('score_${widget.ageGroup}_${widget.difficulty}') ?? 0;
    });
  }

  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('score_${widget.ageGroup}_${widget.difficulty}', _score);
  }

  void _generateQuestion() {
    final rand = Random();
    setState(() {
      _showFeedback = false;
    });
    
    switch (widget.ageGroup) {
      case 'elementary':
        if (widget.difficulty == 'easy') {
          _operator = rand.nextBool() ? '+' : '-';
          _operand1 = rand.nextInt(20) + 1;
          _operand2 = rand.nextInt(20) + 1;
          if (_operator == '-' && _operand2 > _operand1) {
            final temp = _operand1;
            _operand1 = _operand2;
            _operand2 = temp;
          }
        } else if (widget.difficulty == 'medium') {
          _operator = '×';
          _operand1 = rand.nextInt(10) + 1;
          _operand2 = rand.nextInt(10) + 1;
        } else {
          _operator = '÷';
          _operand2 = rand.nextInt(9) + 2;
          int result = rand.nextInt(10) + 1;
          _operand1 = _operand2 * result;
        }
        break;
      case 'middle':
        if (widget.difficulty == 'easy') {
          _operator = rand.nextBool() ? '+' : '-';
          _operand1 = rand.nextInt(50) + 1;
          _operand2 = rand.nextInt(50) + 1;
          if (_operator == '-' && _operand2 > _operand1) {
            final temp = _operand1;
            _operand1 = _operand2;
            _operand2 = temp;
          }
        } else if (widget.difficulty == 'medium') {
          _operator = '×';
          _operand1 = rand.nextInt(12) + 1;
          _operand2 = rand.nextInt(12) + 1;
        } else {
          _operator = '÷';
          _operand2 = rand.nextInt(11) + 2;
          int result = rand.nextInt(12) + 1;
          _operand1 = _operand2 * result;
        }
        break;
      case 'upper':
        if (widget.difficulty == 'easy') {
          _operator = rand.nextBool() ? '+' : '-';
          _operand1 = rand.nextInt(100) + 1;
          _operand2 = rand.nextInt(100) + 1;
          if (_operator == '-' && _operand2 > _operand1) {
            final temp = _operand1;
            _operand1 = _operand2;
            _operand2 = temp;
          }
        } else if (widget.difficulty == 'medium') {
          _operator = '×';
          _operand1 = rand.nextInt(15) + 1;
          _operand2 = rand.nextInt(15) + 1;
        } else {
          _operator = '÷';
          _operand2 = rand.nextInt(12) + 2;
          int result = rand.nextInt(15) + 1;
          _operand1 = _operand2 * result;
        }
        break;
      default:
        _operator = '+';
        _operand1 = rand.nextInt(20) + 1;
        _operand2 = rand.nextInt(20) + 1;
    }
    _controller.clear();
  }

  int _calculateAnswer() {
    switch (_operator) {
      case '+':
        return _operand1 + _operand2;
      case '-':
        return _operand1 - _operand2;
      case '×':
        return _operand1 * _operand2;
      case '÷':
        return _operand1 ~/ _operand2;
      default:
        return 0;
    }
  }

  void _checkAnswer() {
    final userAnswer = int.tryParse(_controller.text);
    if (userAnswer == null) return;
    final correct = _calculateAnswer();
    
    setState(() {
      _isCorrect = userAnswer == correct;
      _showFeedback = true;
    });
    
    if (_isCorrect) {
      setState(() {
        _score += 1;
      });
    }
    
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _questionCount += 1;
      });
      _saveScore();
      if (_questionCount >= _maxQuestions) {
        _showResultDialog();
      } else {
        _generateQuestion();
      }
    });
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Quiz Completed!', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Text('Your score: $_score / $_maxQuestions', style: const TextStyle(fontSize: 20)),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.difficulty[0].toUpperCase()}${widget.difficulty.substring(1)} Level'),
        backgroundColor: Colors.lightBlue,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.lightBlueAccent, Colors.white],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: _questionCount >= _maxQuestions
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Quiz finished!',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Your score: $_score / $_maxQuestions',
                        style: const TextStyle(fontSize: 20),
                      ),
                      const SizedBox(height: 30),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: const Text('Go Back'),
                      ),
                    ],
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    LinearProgressIndicator(
                      value: _questionCount / _maxQuestions,
                      backgroundColor: Colors.grey[300],
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Question ${_questionCount + 1} of $_maxQuestions',
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 20),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Text(
                          '$_operand1 $_operator $_operand2 = ?',
                          style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (_showFeedback)
                      Text(
                        _isCorrect ? 'Correct! 🎉' : 'Try again!',
                        style: TextStyle(
                          fontSize: 24,
                          color: _isCorrect ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      )
                    else
                      const SizedBox(height: 24),
                    const SizedBox(height: 20),
                    TextField(
                      controller: _controller,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Your answer',
                        hintText: 'Enter your answer here',
                      ),
                      onSubmitted: (_) => _checkAnswer(),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _checkAnswer,
                      child: const Text('Submit Answer'),
                    ),
                    const SizedBox(height: 20),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          'Score: $_score',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}