import 'package:flutter/material.dart';
import 'package:go_form/go_form.dart';

class GoPasswordInput extends FormFieldModelBase<String> {
  final String? label;
  final Widget? prefixIcon;

  const GoPasswordInput({
    required super.name,
    this.label,
    super.validator,
    super.key,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context, FieldController<String> controller) {
    return _GoPasswordField(
      label: label,
      prefixIcon: prefixIcon,
      initialValue: initialValue,
      controller: controller.textController!,
      errorText: controller.error,
    );
  }
}

class _GoPasswordField extends StatefulWidget {
  final String? label;
  final Widget? prefixIcon;
  final String? initialValue;
  final TextEditingController controller;
  final String? errorText;

  const _GoPasswordField({
    required this.controller,
    this.label,
    this.prefixIcon,
    this.initialValue,
    this.errorText,
  });

  @override
  State<_GoPasswordField> createState() => _GoPasswordFieldState();
}

class _GoPasswordFieldState extends State<_GoPasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: widget.label,
        prefixIcon: widget.prefixIcon,
        errorText: widget.errorText,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        suffixIcon: IconButton(
          onPressed: () => setState(() => _obscure = !_obscure),
          icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
        ),
      ),
      obscureText: _obscure,
      keyboardType: TextInputType.text,
      enableSuggestions: false,
      autocorrect: false,
      autofillHints: const [AutofillHints.password],
      obscuringCharacter: '•',
      controller: widget.controller,
      textInputAction: TextInputAction.done,
    );
  }
}
