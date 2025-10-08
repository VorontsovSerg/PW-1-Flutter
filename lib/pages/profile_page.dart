import 'package:flutter/material.dart';
import '../widgets/text_field.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ProfilePage(),
  ));
}

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: 'Воронцов Сергей Сергеевич');
  final _emailController = TextEditingController(text: 'test123@mail.ru');
  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Профиль', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              SizedBox(height: 32),
              CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/images/avatar.png'), // Аватар
              ),
              SizedBox(height: 16),
              CustomTextField(
                label: 'ФИО',
                icon: Icons.person,
                controller: _nameController,
                focusNode: _nameFocus,
                nextFocusNode: _emailFocus,
                validatorType: 'name',
              ),
              SizedBox(height: 16),
              CustomTextField(
                label: 'Email',
                icon: Icons.email,
                controller: _emailController,
                focusNode: _emailFocus,
                validatorType: 'email',
              ),
              SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // Сохранение данных (заглушка)
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Данные сохранены')));
                  }
                },
                child: Text('Сохранить'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}