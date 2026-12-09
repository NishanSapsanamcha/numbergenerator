import 'package:material_ui/material_ui.dart';
import 'package:numbergenerator/models/number_generator_model.dart';
import 'package:numbergenerator/widgets/my_button_widget.dart';
import 'package:numbergenerator/widgets/my_number_box_widget.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  final NumberGeneratorModel numberGeneratorModel = NumberGeneratorModel();

  final _gap = SizedBox(height: 8);

  void checkAnswer(bool isFirstClicked) {
    setState(() {
      numberGeneratorModel.checkAnswer(isFirstClicked);
    });
  }

  void playAgain() {
    setState(() {
      numberGeneratorModel.reset();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool gameOver = numberGeneratorModel.isGameOver;
    return Scaffold(
      backgroundColor: Colors.amber[100],
      appBar: AppBar(title: Text("Number Generator"), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Round ko info
              Text(
                gameOver
                    ? "Game Over"
                    : "Round ${numberGeneratorModel.round + 1} / ${NumberGeneratorModel.totalRounds}",
                textAlign: TextAlign.center,
              ),
              _gap,
              _gap,

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  MyNumberBoxWidget(
                    number: numberGeneratorModel.firstNumber,
                    onTap: () => checkAnswer(true),
                    disabled: gameOver,
                  ),
                  MyNumberBoxWidget(
                    number: numberGeneratorModel.secondNumber,
                    onTap: () => checkAnswer(false),
                    disabled: gameOver,
                  ),
                ],
              ),
              _gap,
              _gap,

              Text(
                "Result",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              _gap,
              Text(
                "Correct : ${numberGeneratorModel.correct}",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
              Text(
                "Incorrect : ${numberGeneratorModel.incorrect}",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
              _gap,
              if (gameOver) ...[
                Text(
                  numberGeneratorModel.isWin ? "You  won" : "You Lose",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: numberGeneratorModel.isWin
                        ? Colors.green
                        : Colors.red,
                  ),
                ),
                _gap,

                MyButtonWidget(text: "Play Again", onPressed: playAgain),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
