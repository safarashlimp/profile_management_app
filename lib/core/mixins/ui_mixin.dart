import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

mixin UiMixin {
  // -------------------------------
  // LABEL WRAPPER
  // -------------------------------
  Widget _labelWrapper(
    String label,
    Widget field, {
    Color labelColor = Colors.white,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: labelColor,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 4),
          field,
        ],
      ),
    );
  }

  // -------------------------------
  // BASE INPUT DECORATION
  // -------------------------------
  InputDecoration _baseInputDecoration({
    Widget? suffixIcon,
    Color borderColor = Colors.white,
    Color fillColor = Colors.transparent,
    String? hintText,
    Color hintColor = Colors.white70,
    String? helperText,
  }) {
    final baseBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: borderColor, width: 1.5),
    );

    return InputDecoration(
      filled: true,
      fillColor: fillColor,
      hintText: hintText,
      hintStyle: TextStyle(color: hintColor, fontSize: 12),
      suffixIcon: suffixIcon,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      border: baseBorder,
      enabledBorder: baseBorder,
      focusedBorder: baseBorder.copyWith(
        borderSide: BorderSide(color: borderColor, width: 2),
      ),
      errorStyle: const TextStyle(height: 0, fontSize: 0),
      helperText: helperText,
    );
  }

  // -------------------------------
  // NORMAL INPUT FIELD
  // -------------------------------
  Widget buildInputTextField({
    String? label,
    required TextEditingController controller,
    String type = 'text',
    String? hintText,
    String? Function(String?)? validator,
    double width = double.infinity,
    double height = 30,
    Color labelColor = Colors.white,
    Color textColor = Colors.white,
    Color borderColor = Colors.white,
    Color hintColor = Colors.white70,
  }) {
    // Keyboard type selection
    TextInputType keyboardType = TextInputType.text;
    List<TextInputFormatter>? inputFormatters;

    if (type == 'number') {
      keyboardType = TextInputType.number;
      inputFormatters = [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(6),
      ];
    } else if (type == 'mobile') {
      keyboardType = TextInputType.phone;
      inputFormatters = [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(10),
      ];
    } else if (type == 'regno') {
      keyboardType = TextInputType.text;
      inputFormatters = [
        LengthLimitingTextInputFormatter(9),
      ];
    } else {
      keyboardType = TextInputType.text;
      inputFormatters = [
        LengthLimitingTextInputFormatter(40),
      ];
    }

    final textField = SizedBox(
      width: width,
      height: height,
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        style: TextStyle(color: textColor, fontSize: 14),
        maxLength: type == 'mobile'
            ? 10
            : type == 'number'
                ? 6
                : type == 'regno'
                    ? 9
                    : 40,
        buildCounter: (_, {required currentLength, required isFocused, maxLength}) => null,
        decoration: _baseInputDecoration(
          borderColor: borderColor,
          hintText: hintText,
          hintColor: hintColor,
        ),
        validator: validator,
      ),
    );

    return label != null && label.isNotEmpty
        ? _labelWrapper(label, textField, labelColor: labelColor)
        : textField;
  }

  // -------------------------------
  // DATE FIELD
  // -------------------------------
  Widget buildDateField({
    required BuildContext context,
    required String label,
    required TextEditingController controller,
    Color labelColor = Colors.white,
    Color textColor = Colors.white,
    Color borderColor = Colors.white,
    Color iconColor = Colors.white,
    Widget? suffixIcon,
    String? Function(String?)? validator,
  }) {
    return _labelWrapper(
      label,
      SizedBox(
        height: 30,
        child: TextFormField(
          controller: controller,
          readOnly: true,
          style: TextStyle(color: textColor, fontSize: 14),
          validator: validator,
          decoration: _baseInputDecoration(
            suffixIcon: suffixIcon ??
                Icon(Icons.calendar_month, color: iconColor, size: 18),
            borderColor: borderColor,
          ),
          onTap: () async {
            final DateTime? pickedDate = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(1900),
              lastDate: DateTime(2100),
            );

            if (pickedDate != null) {
              controller.text =
                  "${pickedDate.day.toString().padLeft(2, '0')}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.year}";
            }
          },
        ),
      ),
      labelColor: labelColor,
    );
  }

  // -------------------------------
  // BUTTON
  // -------------------------------
  Widget buildActionButton(
    String label,
    VoidCallback onPressed, {
    double width = 100,
    double height = 36,
    Color backgroundColor = Colors.white,
    Color foregroundColor = const Color(0xFF406AD7),
    IconData? icon,
    TextStyle? labelStyle,
  }) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: labelStyle ??
                  const TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
            ),
            if (icon != null) ...[
              const SizedBox(width: 8),
              Icon(icon, size: 16),
            ],
             ],
        ),
      ),
    );
  }

  // -------------------------------
  // DROPDOWN
  // -------------------------------
  Widget buildDropdownField<T>({
    String? label,
    required T? selectedValue,
    required List<T> items,
    required void Function(T?) onChanged,
    String? Function(T?)? validator,
    String? hintText,
    double width = double.infinity,
    double height = 30,
    Color labelColor = Colors.white,
    Color borderColor = Colors.white,
    Color iconColor = Colors.white,
    Color dropdownBgColor = Colors.white,
    Color dropdownTextColor = Colors.black87,
    Color selectedTextColor = Colors.white,
  }) {
    final dropdown = SizedBox(
      width: width,
      height: height,
      child: DropdownButtonFormField<T>(
        value: selectedValue,
        items: items
            .map(
              (e) => DropdownMenuItem<T>(
                value: e,
                child: Text(
                  e.toString(),
                  style: TextStyle(color: dropdownTextColor, fontSize: 14),
                ),
              ),
            )
            .toList(),
        onChanged: onChanged,
        decoration: _baseInputDecoration(
          borderColor: borderColor,
          hintText: hintText,
        ),
        validator: validator,
        dropdownColor: dropdownBgColor,
        icon: Icon(Icons.arrow_drop_down, color: iconColor),
        selectedItemBuilder: (context) {
          return items.map((e) {
            return Text(
              e.toString(),
              style: TextStyle(color: selectedTextColor, fontSize: 14),
            );
          }).toList();
        },
      ),
    );

    return label != null
        ? _labelWrapper(label, dropdown, labelColor: labelColor)
        : dropdown;
  }
}
