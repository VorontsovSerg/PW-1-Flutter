import 'package:flutter/material.dart';
import 'register_page.dart';
import 'profile_page.dart';
import '../widgets/text_field.dart'; // Импорт кастомного виджета

class LoginPage extends StatefulWidget {
  final Map<String, String>? userData; // Данные пользователя из регистрации

  const LoginPage({super.key, this.userData});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _emailFocus = FocusNode();
  final _passFocus = FocusNode();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _emailFocus.dispose();
    _passFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Вход')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Добро пожаловать', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('Войдите в свой аккаунт'),
                SizedBox(height: 32),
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
                  validatorType: 'password',
                ),
                SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final savedEmail = widget.userData?['email'] ?? 'ivan.ivanov@mail.ru';
                      final savedPassword = widget.userData?['password'] ?? 'Pass123+';
                      if (_emailCtrl.text == savedEmail && _passCtrl.text == savedPassword) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Вход выполнен!')),
                        );
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProfilePage(
                              email: savedEmail,
                              name: widget.userData?['name'] ?? 'Воронцов Сергей Сергеевич',
                            ),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Неверный email или пароль')),
                        );
                      }
                    }
                  },
                  child: const Text('Войти'),
                ),
                SizedBox(height: 8),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const RegisterPage()),
                    );
                  },
                  child: const Text('Нет аккаунта? Зарегистрируйтесь'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}