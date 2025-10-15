import 'package:flutter/material.dart';
import 'login_page.dart';
import '../widgets/text_field.dart'; // Импорт кастомного виджета

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _passFocus = FocusNode();
  final _confirmFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _passCtrl.addListener(() {
      setState(() {}); // Перестраивает форму для обновления passwordToMatch
    });
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    _nameFocus.dispose();
    _emailFocus.dispose();
    _passFocus.dispose();
    _confirmFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Регистрация')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Регистрация', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 32),
                CustomTextField(
                  label: 'Имя',
                  icon: Icons.person,
                  controller: _nameCtrl,
                  focusNode: _nameFocus,
                  nextFocusNode: _emailFocus,
                  validatorType: 'name',
                ),
                SizedBox(height: 16),
                CustomTextField(
                  label: 'Email',
                  icon: Icons.email,
                  controller: _emailCtrl,
                  focusNode: _emailFocus,
                  nextFocusNode: _passFocus,
                  validatorType: 'email',
                ),
                SizedBox(height: 16),
                CustomTextField(
                  label: 'Пароль',
                  icon: Icons.lock,
                  isPassword: true,
                  controller: _passCtrl,
                  focusNode: _passFocus,
                  nextFocusNode: _confirmFocus,
                  validatorType: 'password',
                ),
                SizedBox(height: 16),
                CustomTextField(
                  label: 'Подтвердите пароль',
                  icon: Icons.lock_outline,
                  isPassword: true,
                  controller: _confirmCtrl,
                  focusNode: _confirmFocus,
                  validatorType: 'confirm',
                  passwordToMatch: _passCtrl.text,
                ),
                SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final userData = {
                        'email': _emailCtrl.text,
                        'password': _passCtrl.text,
                        'name': _nameCtrl.text, // Сохраняем имя
                      };
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Аккаунт создан!')),
                      );
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => LoginPage(userData: userData),
                        ),
                      );
                    }
                  },
                  child: const Text('Зарегистрироваться'),
                ),
                SizedBox(height: 8),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginPage()),
                    );
                  },
                  child: const Text('Уже есть аккаунт? Войти'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}