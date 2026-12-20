import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final TextEditingController pController = new TextEditingController();
  final TextEditingController iController = new TextEditingController();
  final TextEditingController tController = new TextEditingController();

  double result = 0.0;
  final _gap = SizedBox(height: 20);
  final _globalKey = GlobalKey<FormState>();

  String? validateValues(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter a number";
    }
    return null;
  }

  void calculateSI() {
    if (!_globalKey.currentState!.validate()) return;

    final principal = double.parse(pController.text.trim());
    final interest = double.parse(iController.text.trim());
    final time = double.parse(tController.text.trim());

    setState(() {
      result = (principal * interest * time) / 100;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Form(
        key: _globalKey,
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            children: [
              TextFormField(
                controller: pController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter Principal Amount",
                  filled: true,
                  fillColor: Colors.white,
                  iconColor: Colors.white,
                  border: OutlineInputBorder(),
                ),
                validator: validateValues,
              ),
              _gap,
              TextFormField(
                controller: iController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter the Interest Rate",
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white, width: 1.5),
                  ),
                ),
                validator: validateValues,
              ),
              _gap,
              TextFormField(
                controller: tController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter the Time",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(),
                ),
                validator: validateValues,
              ),
              _gap,
              _gap,
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => calculateSI(),
                  child: Text("Calculate Simple Interest"),
                ),
              ),
              _gap,
              Text(
                "The Simple Interest is $result",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
