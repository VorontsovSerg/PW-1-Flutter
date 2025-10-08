import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String label;
  final IconData icon;
  final bool isPassword;
  final TextEditingController controller;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final String? validatorType; // 'name', 'email', 'password', 'confirm'
  final String? passwordToMatch; // For 'confirm' type

  const CustomTextField({
    super.key,
    required this.label,
    required this.icon,
    this.isPassword = false,
    required this.controller,
    this.focusNode,
    this.nextFocusNode,
    this.validatorType,
    this.passwordToMatch,
  });

  @override
  _CustomTextFieldState createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;

  String? _validator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Поле не может быть пустым';
    }
    if (widget.validatorType == 'name') {
      if (!RegExp(r'^[a-zA-Zа-яА-Я\s]+$').hasMatch(value)) {
        return 'ФИО может содержать только буквы и пробелы';
      }
    } else if (widget.validatorType == 'email') {
      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
        return 'Некорректный формат email';
      }
    } else if (widget.validatorType == 'password') {
      if (!RegExp(r'^(?=.*[a-zA-Z])(?=.*\d)(?=.*[+\-_])[a-zA-Z\d+\-_]{6,}$').hasMatch(value)) {
        return 'Пароль: минимум 6 символов, буквы, цифры, +_-';
      }
    } else if (widget.validatorType == 'confirm') {
      if (value != widget.passwordToMatch) {
        return 'Пароли не совпадают';
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      obscureText: widget.isPassword && _obscureText,
      decoration: InputDecoration(
        labelText: widget.label,
        prefixIcon: Icon(widget.icon),
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility),
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
              )
            : null,
        border: OutlineInputBorder(),
      ),
      validator: _validator,
      onFieldSubmitted: (value) {
        if (widget.nextFocusNode != null) {
          FocusScope.of(context).requestFocus(widget.nextFocusNode);
        }
      },
    );
  }
}