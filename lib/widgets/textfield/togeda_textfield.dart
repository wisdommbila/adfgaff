import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:country_picker/country_picker.dart';

class TogedaTextField extends StatefulWidget {
  TogedaTextField({
    super.key,
    this.controller,
    this.validator,
    this.keyboardType,
    this.suffixIcon,
    this.obscureText,
    this.labelText,
    this.isPhoneNumber = false,
    this.onCountryChanged,
    this.initialCountryCode,
  });

  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final String? labelText;
  final TextInputType? keyboardType;
  final Widget? suffixIcon;
  final bool? obscureText;
  final bool isPhoneNumber;
  final ValueChanged<Country>? onCountryChanged;
  final String? initialCountryCode;

  @override
  State<TogedaTextField> createState() => _TogedaTextFieldState();
}

class _TogedaTextFieldState extends State<TogedaTextField> {
  Country selectedCountry = Country.parse('NG'); // Default to Nigeria

  @override
  void initState() {
    super.initState();
    if (widget.initialCountryCode != null) {
      // Try to find country by phone code
      try {
        selectedCountry = Country.tryParse(widget.initialCountryCode!) ??
            Country.parse('NG');
      } catch (e) {
        selectedCountry = Country.parse('NG');
      }
    }
  }

  void _showCountryPicker() {
    showCountryPicker(
      context: context,
      showPhoneCode: true,
      onSelect: (Country country) {
        setState(() {
          selectedCountry = country;
        });
        widget.onCountryChanged?.call(country);
      },
      countryListTheme: CountryListThemeData(
        flagSize: 25,
        backgroundColor: Colors.white,
        textStyle: GoogleFonts.ubuntu(
          fontSize: 16,
          color: Colors.black87,
        ),
        bottomSheetHeight: 500,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
        inputDecoration: InputDecoration(
          labelText: 'Search',
          hintText: 'Start typing to search',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderSide: BorderSide(
              color: const Color(0xff282828).withAlpha(20),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCountryCodePrefix() {
    return GestureDetector(
      onTap: _showCountryPicker,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        decoration: BoxDecoration(
          border: Border(
            right: BorderSide(
              color: const Color(0xff282828).withAlpha(15),
              width: 1,
            ),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              selectedCountry.flagEmoji,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(width: 6),
            Text(
              '+${selectedCountry.phoneCode}',
              style: GoogleFonts.ubuntu(
                fontWeight: FontWeight.w500,
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.arrow_drop_down,
              color: Colors.grey[600],
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: widget.obscureText ?? false,
      keyboardType: widget.isPhoneNumber
          ? TextInputType.phone
          : (widget.keyboardType ?? TextInputType.emailAddress),
      inputFormatters: widget.isPhoneNumber
          ? [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(15),
      ]
          : null,
      decoration: InputDecoration(
        labelText: widget.labelText,
        suffixIcon: widget.suffixIcon,
        prefixIcon: widget.isPhoneNumber ? _buildCountryCodePrefix() : null,
        prefixIconConstraints: widget.isPhoneNumber
            ? const BoxConstraints(minWidth: 0, minHeight: 0)
            : null,
        labelStyle: GoogleFonts.ubuntu(
          fontWeight: FontWeight.w300,
          fontSize: 12,
          color: Colors.black.withAlpha(80),
        ),
        hintStyle: GoogleFonts.ubuntu(
          fontWeight: FontWeight.w500,
          fontSize: 17,
          color: Colors.black,
        ),
        fillColor: const Color.fromRGBO(196, 196, 196, 0.05),
        filled: true,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(
            width: 1,
            color: const Color(0xff282828).withAlpha(15),
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(
            width: 1,
            color: const Color.fromRGBO(40, 40, 40, 0.15),
          ),
        ),
      ),
      validator: widget.validator,
    );
  }
}
