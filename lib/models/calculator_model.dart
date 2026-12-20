class CalculatorModel {
  final double firstNumber;

  final double secondNumber;

  CalculatorModel({required this.firstNumber, required this.secondNumber});

  double add() => firstNumber + secondNumber;

  double subtract() => firstNumber - secondNumber;

  double multiply() => firstNumber * secondNumber;

  double? divide() {
    if (secondNumber == 0) return null;
    return firstNumber / secondNumber;
  }

  double? calculate(String operator) {
    switch (operator) {
      case "+":
        return add();
      case "-":
        return subtract();
      case "*":
        return multiply();
      case "/":
        return divide();
      default:
        return null;
    }
  }
}
