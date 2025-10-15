import 'package:flutter/material.dart';
import '../widgets/text_field.dart';

class ProfilePage extends StatefulWidget {
  final String email;
  final String name;

  ProfilePage({super.key, required this.email, required this.name}); // Обязательные параметры

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.name; // Устанавливаем зарегистрированное имя
    _emailController.text = widget.email; // Устанавливаем зарегистрированный email
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _nameFocus.dispose();
    _emailFocus.dispose();
    super.dispose();
  }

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
                radius: 80, // Увеличен радиус с 50 до 80
                backgroundImage: AssetImage('assets/images/avatar.png'), // Аватар
              ),
              SizedBox(height: 16),
              Text(
                'Имя: ${widget.name}', // Отображение зарегистрированного имени
                style: TextStyle(fontSize: 18),
              ),
              SizedBox(height: 8),
              Text(
                'Email: ${widget.email}', // Отображение зарегистрированного email
                style: TextStyle(fontSize: 18),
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