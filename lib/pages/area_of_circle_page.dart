import 'package:class_work3/widgets/my_textformfield_widget.dart';
import 'package:material_ui/material_ui.dart';

class AreaOfCirclePage extends StatefulWidget {
  const new({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  final TextEditingController radiusController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  double? area;

  @override
  void dispose() {
    radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Area of Circle")),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            children: [
              MyTextFormFieldWidget(
                controller: radiusController,
                labelText: "Enter radius",
                errorText: "Please enter a valid radius",
              ),
              SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final radius = double.parse(radiusController.text.trim());
                      setState(() {
                        area = 3.141592653589793 * radius * radius;
                      });
                    }
                  },
                  child: Text("Calculate"),
                ),
              ),
              SizedBox(height: 8),
              if (area != null)
                Text(
                  "Area: $area",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
