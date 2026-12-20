import 'package:classwork_three/widgets/input_text_field_widget.dart';
import 'package:material_ui/material_ui.dart';

class AreaOfCirclePage extends StatefulWidget {
  const AreaOfCirclePage({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  final TextEditingController radiusController = new TextEditingController();

  double result = 0.0;

  String? validateValue(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter a value dont leave empty field";
    }
    return null;
  }

  void calculateArea() {
    if (!_globalKey.currentState!.validate()) return;

    final radius = double.parse(radiusController.text.trim());

    setState(() {
      result = 3.14 * (radius * radius);
    });
  }

  final _gap = SizedBox(height: 10);
  final _globalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Form(
        key: _globalKey,
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              _gap,
              _gap,
              InputTextField(
                controller: radiusController,
                labelText: "Enter the radius",
                errorMessage: "Please fill in the radius",
              ),
              _gap,
              Text(
                "The default value of Pi is 3.14.",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              _gap,
              ElevatedButton(
                onPressed: () => calculateArea(),
                child: Text("Calculate Area"),
              ),

              Text(
                "The area of circle is $result",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 23,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
