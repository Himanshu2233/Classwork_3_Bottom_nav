import 'package:class_work3/model/arithmetic_model.dart';
import 'package:class_work3/widgets/my_button_widget.dart';
import 'package:class_work3/widgets/my_textformfield_widget.dart';
import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const new({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  //variables declare
  final TextEditingController firstController = TextEditingController();

  final TextEditingController secondController = TextEditingController();

  String? result;

  final _gap = SizedBox(height: 8);

  // Operation Calculation
  void calculate(String operator) {
    if (!_globalKey.currentState!.validate()) return;
    final first = double.parse(firstController.text.trim());
    final second = double.parse(secondController.text.trim());

    // Business Logic
    final ArithmeticModel arithmeticModel = ArithmeticModel(
      first: first,
      second: second,
    );

    final answer = arithmeticModel.calculate(operator);
    setState(() {
      if (answer == null) {
        result = operator == '/'
            ? "Cannot divide by zero"
            : "Invalid operation";
      } else {
        result = "$answer";
      }
    });
  }

  //key
  final _globalKey = GlobalKey<FormState>();

  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Arithmetic operations"), centerTitle: true),
      body: Form(
        key: _globalKey,
        child: Padding(
          padding: EdgeInsets.all(8),
          child: SingleChildScrollView(
            child: Column(
              children: [
                MyTextFormFieldWidget(
                  controller: firstController,
                  labelText: "Enter first no",
                  errorText: "Please enter a valid First number",
                ),
                _gap,
                MyTextFormFieldWidget(
                  controller: secondController,
                  labelText: "Enter second no",
                  errorText: "Please enter a valid Second number",
                ),
                _gap,
                MyButtonWidget(text: "Add", onPressed: () => calculate('+')),
                _gap,
                MyButtonWidget(
                  text: "Subtract",
                  onPressed: () => calculate('-'),
                ),
                _gap,
                MyButtonWidget(
                  text: "Multiply",
                  onPressed: () => calculate('*'),
                ),
                _gap,
                MyButtonWidget(text: "Divide", onPressed: () => calculate('/')),
                _gap,
                Text(
                  "Result: $result",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
