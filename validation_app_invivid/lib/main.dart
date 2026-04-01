import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DateValidationScreen(),
    );
  }
}

class DateValidationScreen extends StatefulWidget {
  @override
  _DateValidationScreenState createState() => _DateValidationScreenState();
}

class _DateValidationScreenState extends State<DateValidationScreen> {

  final _formKey = GlobalKey<FormBuilderState>();


  void _validateForm() {
    if (_formKey.currentState?.saveAndValidate() ?? false) {
  
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Валідація успішна! Дату введено коректно.'),
          backgroundColor: Colors.green,
        ),
      );
    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Помилка валідації. Перевірте формат дати.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Валідація Дати')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: FormBuilder(
          key: _formKey, 
          child: Column(
            children: [
              FormBuilderTextField(
                name: 'date_input',

                keyboardType: TextInputType.datetime, 
                decoration: InputDecoration(
                  labelText: 'Дата',
                  hintText: 'DD.MM.YYYY (наприклад, 25.10.2023)', 
                  border: OutlineInputBorder(),
                ),
     
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Поле не може бути порожнім';
                  }
                  
             
                  final dateRegex = RegExp(
                      r'^(0[1-9]|[12][0-9]|3[01])\.(0[1-9]|1[012])\.\d{4}$');
                  
                  if (!dateRegex.hasMatch(value)) {
                    return 'Невірний формат. Використовуйте DD.MM.YYYY';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _validateForm, 
                child: Text('Перевірити дату'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}