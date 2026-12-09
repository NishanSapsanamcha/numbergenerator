import 'dart:math';

// Business logic for number generator
class NumberGeneratorModel {
  // Total round 10
  static const int totalRounds = 10;

  final Random _random = Random();

  int firstNumber = 0;
  int secondNumber = 0;
  int round = 0;
  int correct = 0;
  int incorrect = 0;

  NumberGeneratorModel() {
    generateNumbers();
  }
  // 10 rounds check garne
  bool get isGameOver => round >= totalRounds;

  // 5 vanda dherai correct answer ho check garcha
  bool get isWin => correct > 5;

  // 1 to 100 random number generate hunca tara same hudaena
  void generateNumbers() {
    firstNumber = _random.nextInt(100) + 1;
    do {
      secondNumber = _random.nextInt(100) + 1;
    } while (secondNumber == firstNumber);
  }

  void checkAnswer(bool isFirstClicked) {
    if (isGameOver) return;

    final bool isCorrect = isFirstClicked
        ? firstNumber > secondNumber
        : secondNumber > firstNumber;

    if (isCorrect) {
      correct++;
    } else {
      incorrect++;
    }
    round++;
    // Round sakio vaney naya num
    if (!isGameOver) {
      generateNumbers();
    }
  }

  // Play again wala
  void reset() {
    round = 0;
    correct = 0;
    incorrect = 0;
    generateNumbers();
  }
}
