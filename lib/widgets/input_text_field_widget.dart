import 'package:material_ui/material_ui.dart';

class InputTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String errorMessage;
  final bool isObscure;
  const InputTextField({
    super.key,
    required this.controller,
    required this.labelText,
    required this.errorMessage,
    this.isObscure = false,
  });

  //validation
  String? validateNumber(String? value) {
    if (value == null || value.isEmpty) {
      return errorMessage;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isObscure,
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: labelText,
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.numbers),
        suffixIcon: IconButton(
          onPressed: () {
            controller.clear();
          },
          icon: Icon(Icons.clear),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF052dad), width: 3),
          borderRadius: BorderRadius.circular(20),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Color(0xFF052dad), width: 3),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.deepOrange, width: 3),
          borderRadius: BorderRadius.circular(20),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.deepOrange, width: 3),
        ),
      ),
      cursorColor: Colors.blue,
      validator: validateNumber,
    );
  }
}
