import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: MergeStackExample(),
    debugShowCheckedModeBanner: false,
  ));
}

class MergeStackExample extends StatelessWidget {
  const MergeStackExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          height: 300,
          width: 300,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // 1-chi Stack ichidagi container
              Stack(
                children: [
                  Container(
                    height: 150,
                    width: 150,
                    color: Colors.purple,
                  ),
                ],
              ),

              // 2-chi Stack ichidagi container
              Stack(
                children: [
                  Container(
                    height: 150,
                    width: 150,
                    margin: const EdgeInsets.only(top: 80, left: 80),
                    color: Colors.pink,
                  ),
                ],
              ),

              // Ularning birlashgan joyiga qo‘yiladigan 3-chi Stack ichidagi container
              Stack(
                children: [
                  Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
