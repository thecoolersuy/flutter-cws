import 'package:classwork_three/models/calculator_model.dart';
import 'package:classwork_three/widgets/button_widget.dart';
import 'package:classwork_three/widgets/input_text_field_widget.dart';
import 'package:material_ui/material_ui.dart';

class ArithmeticOperationPage extends StatefulWidget {
  const ArithmeticOperationPage({super.key});

  @override
  State<ArithmeticOperationPage> createState() =>
      _ArithmeticOperationPageState();
}

class _ArithmeticOperationPageState extends State<ArithmeticOperationPage> {
  //controllers for controlling input values
  //variable declare

  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();
  String? result;
  final _gap = SizedBox(height: 8);
  //key
  final _globalKey = GlobalKey<FormState>();

  //operation calculation
  void calculate(String operator) {
    if (!_globalKey.currentState!.validate()) return;

    final first = double.parse(firstController.text.trim());
    final second = double.parse(secondController.text.trim());

    final CalculatorModel calculatorModel = CalculatorModel(
      firstNumber: first,
      secondNumber: second,
    );
    final answer = calculatorModel.calculate(operator);

    setState(() {
      result = "$answer";
    });
  }

  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Form(
        key: _globalKey,
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            children: [
              _gap,
              _gap,
              InputTextField(
                controller: firstController,
                labelText: "Enter your first number",
                errorMessage: "Please enter the first number",
              ),
              _gap,
              _gap,
              InputTextField(
                controller: secondController,
                labelText: "Enter your second number",
                errorMessage: "Please enter the second number",
              ),
              _gap,
              Button(text: "+", onPressed: () => calculate('+')),
              _gap,
              Button(text: "-", onPressed: () => calculate('-')),
              _gap,
              Button(text: "*", onPressed: () => calculate('*')),
              _gap,
              Button(text: "/", onPressed: () => calculate('/')),
              _gap,
              _gap,
              _gap,
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.deepOrange,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  "Result: $result",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              _gap,
              _gap,
            ],
          ),
        ),
      ),
    );
  }
}
