import 'dart:math';
import 'package:flutter/material.dart';
import 'package:quizzly_app/screens/quiz_screen.dart';
import 'package:quizzly_app/screens/home_screen.dart';
import 'package:confetti/confetti.dart';

class ResultScreen extends StatefulWidget {
  final int score;
  final int correctCount;
  final int wrongCount;

  const ResultScreen({
    Key? key,
    required this.score,
    required this.correctCount,
    required this.wrongCount,
  }) : super(key: key);

  @override
  _ResultScreenState createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 5),
    );
    if (widget.score >= 100) {
      _confettiController.play();
    }
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F1F8),
      body: Stack(
        children: [
          _buildTopBackground(context),

          SafeArea(
            child: Column(
              children: [
                SizedBox(height: screenHeight * 0.02), 
                _buildScoreCard(context),
                SizedBox(height: screenHeight * 0.03), 
                _buildStatsCard(context),
                const Spacer(), 
                _buildButtons(context),
                SizedBox(height: screenHeight * 0.1), 
              ],
            ),
          ),
          
          Positioned(
            top: screenHeight * 0.05,
            left: screenWidth * 0.05, 
            child: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: 30,
              ),
            ),
          ),
          
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: pi / 2,
              emissionFrequency: 0.05,
              numberOfParticles: 20,
              gravity: 0.2,
              colors: const [
                Colors.green,
                Colors.blue,
                Colors.pink,
                Colors.orange,
                Colors.purple,
              ],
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
      height: screenHeight * 0.40,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xffd015ff),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(50),
          bottomRight: Radius.circular(50),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: screenHeight * 0.09,
            left: -screenWidth * 0.1,
            child: Container(
              width: screenWidth * 0.24,
              height: screenWidth * 0.24,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: -screenHeight * 0.02,
            right: screenWidth * 0.45,
            child: Container(
              width: screenWidth * 0.24,
              height: screenWidth * 0.24,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: screenHeight * 0.035,
            right: screenWidth * 0.25,
            child: Container(
              width: screenWidth * 0.1,
              height: screenWidth * 0.1,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: screenHeight * 0.1,
            right: -screenWidth * 0.02,
            child: Container(
              width: screenWidth * 0.24,
              height: screenWidth * 0.24,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreCard(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Center(
      child: Stack(
        alignment: Alignment.topCenter,
        clipBehavior: Clip.none,
        children: [
          SizedBox(height: screenWidth * 0.38), 
          Positioned(
            top: screenWidth * 0.07,
            child: Container(
              width: screenWidth * 0.4,
              height: screenWidth * 0.4,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.2),
              ),
            ),
          ),
          Positioned(
            top: screenWidth * 0.11,
            child: Container(
              width: screenWidth * 0.32,
              height: screenWidth * 0.32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.4),
              ),
            ),
          ),
          Positioned(
            top: screenWidth * 0.15,
            child: Container(
              width: screenWidth * 0.25,
              height: screenWidth * 0.25,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Your Score',
                    style: TextStyle(
                      fontSize: screenWidth * 0.035,
                      color: const Color(0xffd015ff),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: screenWidth * 0.012),
                  Text(
                    '${widget.score}',
                    style: TextStyle(
                      fontSize: screenWidth * 0.06,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xffd015ff),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCard(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.only(top: screenWidth * 0.1),
      child: Stack(
        children: [
          Container(
            height: screenWidth * 0.38,
            width: screenWidth * 0.80,
            padding: EdgeInsets.all(screenWidth * 0.05),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.6),
                  blurRadius: 4,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsets.only(top: screenWidth * 0.07),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatItem(
                    'Correct',
                    widget.correctCount,
                    const Color(0xff15d045),
                  ),
                  _buildStatItem(
                    'Wrong',
                    widget.wrongCount,
                    const Color(0xffd01515),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, int count, Color color) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: screenWidth * 0.04,
              height: screenWidth * 0.04,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            SizedBox(width: screenWidth * 0.02),
            Text(
              '$count',
              style: TextStyle(
                fontSize: screenWidth * 0.05,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: screenWidth * 0.04,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }

  Widget _buildButtons(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
      child: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const QuizScreen(level: 1),
                ),
              );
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
            child: const Text('Play again', style: TextStyle(fontSize: 20)),
          ),
          SizedBox(height: screenWidth * 0.04),
          ElevatedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const HomeScreen()),
                (Route<dynamic> route) => false,
              );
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
            child: const Text('Home', style: TextStyle(fontSize: 20)),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBackground(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.10,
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
}