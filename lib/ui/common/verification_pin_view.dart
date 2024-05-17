import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/ui/common/app_input_decorator.dart';

class VerificationPinView extends StatelessWidget {
  final TextEditingController _firstCodeController = TextEditingController();
  final TextEditingController _secondCodeController = TextEditingController();
  final TextEditingController _thirdCodeController = TextEditingController();
  final TextEditingController _fourthCodeController = TextEditingController();

  VerificationPinView({super.key});

  void _handleTextChange() {
    String codeOne = _firstCodeController.text.trim();
    String codeTwo = _secondCodeController.text.trim();
    String codeThree = _thirdCodeController.text.trim();
    String codeFour = _fourthCodeController.text.trim();

    String fullCode = codeOne + codeTwo + codeThree + codeFour;
    print("FULL CODE: " + fullCode);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
              child: TextFormField(
                controller: _firstCodeController,
                maxLength: 1,
                onChanged: (value) {
                  _handleTextChange();
                },
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                keyboardType: TextInputType.number,
                style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
                decoration: AppInputDecorator.outlinedDecoration("*",
                    alignHintLeft: false),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
              child: TextFormField(
                controller: _secondCodeController,
                maxLength: 1,
                onChanged: (value) {
                  _handleTextChange();
                },
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                keyboardType: TextInputType.number,
                style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
                decoration: AppInputDecorator.outlinedDecoration("*",
                    alignHintLeft: false),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
              child: TextFormField(
                controller: _thirdCodeController,
                maxLength: 1,
                onChanged: (value) {
                  _handleTextChange();
                },
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                keyboardType: TextInputType.number,
                style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
                decoration: AppInputDecorator.outlinedDecoration("*",
                    alignHintLeft: false),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
              child: TextFormField(
                controller: _fourthCodeController,
                maxLength: 1,
                onChanged: (value) {
                  _handleTextChange();
                },
                keyboardType: TextInputType.number,
                style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                decoration: AppInputDecorator.outlinedDecoration("*",
                    alignHintLeft: false),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
