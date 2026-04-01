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
      home: ValidationScreen(),
    );
  }
}

class ValidationScreen extends StatefulWidget {
  @override
  _ValidationScreenState createState() => _ValidationScreenState();
}

class _ValidationScreenState extends State<ValidationScreen> {
  final _formKey = GlobalKey<FormBuilderState>();


  void _validateForm() {
    if (_formKey.currentState?.saveAndValidate() ?? false) {
   
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Валідація успішна! Email введено правильно.'),
          backgroundColor: Colors.green,
        ),
      );
    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Помилка валідації. Перевірте введені дані.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Валідація Регулярними Виразами')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: FormBuilder(
          key: _formKey, 
          child: Column(
            children: [
              FormBuilderTextField(
                name: 'email',
                decoration: InputDecoration(
                  labelText: 'Email',
                  hintText: 'example@domain.com',
                  border: OutlineInputBorder(),
                ),
            
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Поле не може бути порожнім';
                  }
               
                  final emailRegex = RegExp(
                      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
                  
                  if (!emailRegex.hasMatch(value)) {
                    return 'Невірний формат email';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _validateForm, 
                child: Text('Перевірити'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}