import 'package:class_work3/widgets/my_textformfield_widget.dart';
import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final principalController = TextEditingController();
  final timeController = TextEditingController();
  final rateController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  double? simpleInterest;

  String? validatePositiveNumber(String? value, String fieldName) {
    final number = double.tryParse(value?.trim() ?? "");
    if (number == null) {
      return "Please enter a valid $fieldName";
    }
    if (number < 0) {
      return "$fieldName cannot be negative";
    }
    return null;
  }

  @override
  void dispose() {
    principalController.dispose();
    timeController.dispose();
    rateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Simple Interest"), centerTitle: true),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: SingleChildScrollView(
            child: Column(
              children: [
                MyTextFormFieldWidget(
                  controller: principalController,
                  labelText: "Enter principal",
                  errorText: "Please enter a valid principal",
                ),
                const SizedBox(height: 8),
                MyTextFormFieldWidget(
                  controller: timeController,
                  labelText: "Enter time",
                  errorText: "Please enter a valid time",
                ),
                const SizedBox(height: 8),
                MyTextFormFieldWidget(
                  controller: rateController,
                  labelText: "Enter rate",
                  errorText: "Please enter a valid rate",
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (!formKey.currentState!.validate()) return;

                      final principal = double.parse(
                        principalController.text.trim(),
                      );
                      final time = double.parse(timeController.text.trim());
                      final rate = double.parse(rateController.text.trim());

                      setState(() {
                        simpleInterest = principal * time * rate / 100;
                      });
                    },
                    child: const Text("Calculate"),
                  ),
                ),
                const SizedBox(height: 8),
                if (simpleInterest != null)
                  Text(
                    "Simple Interest: $simpleInterest",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
