import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:quizzly_app/moduls/question.dart';
import 'package:quizzly_app/screens/result_screen.dart';

class QuizScreen extends StatefulWidget {
  final int level;
  const QuizScreen({super.key, required this.level});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<Question> _questions;
  int _currentQuestionIndex = 0;
  int _score = 0;
  int _correctAnswers = 0;
  int _wrongAnswers = 0;
  int _timerDuration = 20;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _questions = _generateQuestions();
    _startTimer();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timerDuration == 0) {
        _handleAnswer(false);
      } else {
        setState(() {
          _timerDuration--;
        });
      }
    });
  }

  void _handleAnswer(bool isCorrect) {
    _timer.cancel();
    if (isCorrect) {
      _score += 10;
      _correctAnswers++;
    } else {
      _wrongAnswers++;
    }

    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _timerDuration = 20;
      });
      _startTimer();
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(
            score: _score,
            correctCount: _correctAnswers,
            wrongCount: _wrongAnswers,
          ),
        ),
      );
    }
  }

  List<Question> _generateQuestions() {
    List<Question> generatedQuestions = [];
    final Random random = Random();

    for (int i = 0; i < 10; i++) {
      int num1, num2;
      String operator;

      if (widget.level == 1) {
        operator = random.nextBool() ? '+' : '-';
        if (operator == '-') {
          num1 = random.nextInt(9) + 2;
          num2 = random.nextInt(num1 - 1) + 1;
        } else {
          num1 = random.nextInt(10) + 1;
          num2 = random.nextInt(10) + 1;
        }
      } else if (widget.level == 2) {
        operator = random.nextBool() ? '*' : '/';
        num2 = random.nextInt(9) + 1;
        if (operator == '/') {
          num1 = (random.nextInt(10) + 1) * num2;
        } else {
          num1 = random.nextInt(10) + 1;
        }
      } else {
        final operators = ['+', '-', '*', '/'];
        operator = operators[random.nextInt(operators.length)];
        if (operator == '-') {
          num1 = random.nextInt(19) + 2;
          num2 = random.nextInt(num1 - 1) + 1;
        } else if (operator == '/') {
          num2 = random.nextInt(19) + 1;
          num1 = (random.nextInt(20) + 1) * num2;
        } else {
          num1 = random.nextInt(20) + 1;
          num2 = random.nextInt(20) + 1;
        }
      }

      final String questionText = '$num1 $operator $num2 = ?';
      double result;
      switch (operator) {
        case '+':
          result = (num1 + num2).toDouble();
          break;
        case '-':
          result = (num1 - num2).toDouble();
          break;
        case '*':
          result = (num1 * num2).toDouble();
          break;
        case '/':
          result = (num1 / num2).toDouble();
          break;
        default:
          result = 0;
      }

      final String correctAnswer = result.toInt().toString();
      List<String> options = [correctAnswer];

      while (options.length < 4) {
        int randomOption;
        if (widget.level <= 2) {
          randomOption = random.nextInt(20) + 1;
        } else {
          randomOption = random.nextInt(40) + 1;
        }

        String optionText = randomOption.toString();
        if (!options.contains(optionText) && optionText != correctAnswer) {
          options.add(optionText);
        }
      }
      options.shuffle();

      generatedQuestions.add(
        Question(
          questionText: questionText,
          options: options,
          correctAnswer: correctAnswer,
        ),
      );
    }
    return generatedQuestions;
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = _questions[_currentQuestionIndex];
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F1F8),
      body: Stack(
        children: [
          _buildTopBackground(context),

          Column(
            children: [
              SizedBox(height: screenHeight * 0.20),
              _buildQuestionCard(currentQuestion),
              SizedBox(height: screenHeight * 0.05),
              _buildOptionButtons(currentQuestion),
              SizedBox(height: screenHeight * 0.03),
            ],
          ),

          Positioned(
            top: screenHeight * 0.05,
            left: screenWidth * 0.05,
            child: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
            ),
          ),

          Positioned(
            bottom: -screenHeight * 0.03,
            left: 0,
            right: 0,
            child: _buildBottomBackground(context),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBackground(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      height: screenHeight * 0.35,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xffd015ff),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: screenHeight * 0.14,
            left: -screenWidth * 0.08,
            child: Container(
              width: screenWidth * 0.25,
              height: screenWidth * 0.25,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: screenHeight * 0.06,
            right: screenWidth * 0.25,
            child: Container(
              width: screenWidth * 0.1,
              height: screenWidth * 0.1,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: -screenHeight * 0.01,
            left: screenWidth / 2 - (screenWidth * 0.175),
            child: Container(
              width: screenWidth * 0.25,
              height: screenWidth * 0.25,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBackground(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: screenHeight * 0.10,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xffe272ff),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
    );
  }

  Widget _buildQuestionCard(Question question) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Center(
      child: Stack(
        alignment: Alignment.topCenter,
        clipBehavior: Clip.none,
        children: [
          Container(
            width: screenWidth * 0.85,
            margin: EdgeInsets.only(top: screenWidth * 0.05),
            padding: EdgeInsets.only(
              top: screenWidth * 0.2,
              left: screenWidth * 0.05,
              right: screenWidth * 0.05,
              bottom: screenWidth * 0.05,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                Text(
                  'Question ${_currentQuestionIndex + 1 < 10 ? '0' : ''}${_currentQuestionIndex + 1}/10',
                  style: const TextStyle(
                    fontSize: 18,
                    color: Color(0xffd015ff),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  question.questionText,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: screenWidth * 0.025, // Responsive top position
            child: Container(
              padding: const EdgeInsets.all(7),
              width: screenWidth * 0.175,
              height: screenWidth * 0.175,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Align(
                alignment: Alignment.center,
                child: SizedBox(
                  height: screenWidth * 0.175,
                  width: screenWidth * 0.175,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CircularProgressIndicator(
                        value: _timerDuration / 20,
                        strokeWidth: 5,
                        color: const Color(0xffd015ff),
                        backgroundColor: Colors.white24,
                      ),
                      Center(
                        child: Text(
                          "$_timerDuration",
                          style: const TextStyle(
                            color: Color(0xffd015ff),
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionButtons(Question question) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: question.options.map((option) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: ElevatedButton(
              onPressed: () {
                bool isCorrect = option == question.correctAnswer;
                _handleAnswer(isCorrect);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                  side: const BorderSide(color: Color(0xffd015ff), width: 2),
                ),
                padding: const EdgeInsets.symmetric(vertical: 18),
                minimumSize: const Size(double.infinity, 50),
              ),
              child: Text(option, style: const TextStyle(fontSize: 20)),
            ),
          );
        }).toList(),
      ),
    );
  }
}
