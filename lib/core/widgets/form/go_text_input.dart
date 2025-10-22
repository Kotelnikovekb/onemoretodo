import 'package:flutter/material.dart';
import 'package:go_form/go_form.dart';

class GoTextInput extends FormFieldModelBase<String> {
  final String? label;
  final Widget? prefixIcon;

  const GoTextInput({
    required super.name,
    this.label,
    super.initialValue,
    super.validator,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context, FieldController<String> controller) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: prefixIcon,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        errorText: controller.error
      ),
      keyboardType: TextInputType.emailAddress,
      initialValue: initialValue,
      onChanged: (s) => controller.onChange(s),

    );
  }
}
