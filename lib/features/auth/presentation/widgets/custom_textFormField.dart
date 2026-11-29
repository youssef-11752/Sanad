import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/core/l10n/l10n_helper.dart';

// Custom text form field
class CustomTextformfield extends StatefulWidget {
  const CustomTextformfield({
    super.key,
    required this.controller,
    required this.bordercolor,
    this.isPassword = false,
    this.icon,
    required this.text,
    required this.fillcolor,
    this.validator,
    this.keyboardType,
    this.inputFormatters,
  });

  // Input settings
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;

  // Field controllers and colors
  final TextEditingController controller;
  final Color bordercolor;
  final Color fillcolor;

  // Field options
  final IconData? icon;
  final String text;
  final bool isPassword;

  @override
  State<CustomTextformfield> createState() => _CustomTextformfieldState();
}

class _CustomTextformfieldState extends State<CustomTextformfield> {
  // Password visibility
  bool isObsecure = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: widget.validator,
      keyboardType: widget.keyboardType,
      inputFormatters: widget.inputFormatters,
      obscureText: widget.isPassword && isObsecure,
      controller: widget.controller,
      style: const TextStyle(color: DarkTeal),

      // Field decoration
      decoration: InputDecoration(
        filled: true,
        fillColor: widget.fillcolor,
        suffixIconColor: DimGray,

        // Password visibility button
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  setState(() {
                    isObsecure = !isObsecure;
                  });
                },
                icon: Icon(
                  isObsecure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
              )
            : null,

        // Field borders
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(width: 1.w, color: widget.bordercolor),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(width: 1.w, color: widget.bordercolor),
        ),

        // Hint text
        hintText: widget.text,
        hintStyle: const TextStyle(color: DimGray),
      ),
    );
  }
}

// Form validators
class Validators {
  Validators._();

  // Email format
  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9]+([._%+\-][a-zA-Z0-9]+)*@[a-zA-Z0-9]+([.\-][a-zA-Z0-9]+)*\.com$',
    caseSensitive: false,
  );

  // Name validation
  static String? name(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return appL10n.valNameRequired;
    if (v.length < 3) return appL10n.valNameShort;
    if (v.length > 30) return appL10n.valNameLong;
    return null;
  }

  // Email validation
  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return appL10n.valEmailRequired;
    if (v.length > 254) return appL10n.valEmailLong;
    if (!_emailRegex.hasMatch(v)) return appL10n.valEmailInvalid;
    return null;
  }

  // City validation
  static String? city(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return appL10n.valCityRequired;
    if (v.length < 3) return appL10n.valCityShort;
    if (v.length > 15) return appL10n.valCityLong;
    return null;
  }

  // Area validation
  static String? area(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return appL10n.valAreaRequired;
    if (v.length < 3) return appL10n.valAreaShort;
    if (v.length > 15) return appL10n.valAreaLong;
    return null;
  }

  // Signup and password change validation
  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return appL10n.valPasswordRequired;
    if (v.contains(' ')) return appL10n.valPasswordSpaces;
    if (v.length < 8) return appL10n.valPasswordShort;
    if (v.length > 64) return appL10n.valPasswordLong;
    if (!RegExp(r'[a-zA-Z]').hasMatch(v)) {
      return appL10n.valPasswordLetter;
    }
    if (!RegExp(r'\d').hasMatch(v)) {
      return appL10n.valPasswordNumber;
    }
    return null;
  }

  // Login password validation
  static String? loginPassword(String? value) {
    if (value == null || value.isEmpty) return appL10n.valPasswordRequired;
    return null;
  }

  // OTP validation
  static String? otp(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return appL10n.valOtpRequired;
    if (!RegExp(r'^\d{6}$').hasMatch(v)) return appL10n.valOtpSixDigits;
    return null;
  }
}
