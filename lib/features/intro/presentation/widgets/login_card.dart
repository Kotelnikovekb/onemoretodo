import 'package:flutter/material.dart';
import 'package:go_form/go_form.dart';

import '../../../../core/widgets/form/go_password_input.dart';
import '../../../../core/widgets/form/go_text_input.dart';

class LoginCard extends StatefulWidget {
  final Future<void> Function()? onSuccess;

  const LoginCard({super.key, this.onSuccess});

  @override
  State<LoginCard> createState() => _LoginCardState();
}

class _LoginCardState extends State<LoginCard> {
  final _formController = FormController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: Colors.white,
      elevation: 0,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Вход', style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            DynamicForm(
              fieldSpacing: 12,
              fields: [
                GoTextInput(
                  name: 'login',
                  prefixIcon: const Icon(Icons.alternate_email_rounded),
                  label: 'Логин',
                  validator: (v) {
                    if (v == null || v.isEmpty) {
                      return 'Укажите логин';
                    }
                    return null;
                  },
                ),
                GoPasswordInput(
                  name: 'password',
                  prefixIcon: const Icon(Icons.lock_rounded),
                  label: 'Пароль',
                  validator: (v) {
                    if (v == null || v.isEmpty) {
                      return 'Укажите пароль';
                    }
                  },
                ),
              ],
              controller: _formController,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Spacer(),
                FilledButton(
                  onPressed: () async {
                    if (!_formController.validate()) {
                      return;
                    }
                    if (_formController.getFieldValue('login') != 'admin' ||
                        _formController.getFieldValue('password') != '1234') {
                      _formController.setError('login', 'Ошибка в логине');
                      return;
                    }
                    if (widget.onSuccess != null) {
                      await widget.onSuccess!();
                    }
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Text('Войти'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }
}
