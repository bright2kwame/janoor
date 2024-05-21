import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/ui/common/app_input_decorator.dart';

class VerificationPinView extends StatefulWidget {
  final Function(String code) textChange;
  const VerificationPinView({Key? key, required this.textChange})
      : super(key: key);
  @override
  State<VerificationPinView> createState() => _VerificationPinViewState();
}

class _VerificationPinViewState extends State<VerificationPinView> {
  final TextEditingController _firstCodeController = TextEditingController();
  final TextEditingController _secondCodeController = TextEditingController();
  final TextEditingController _thirdCodeController = TextEditingController();
  final TextEditingController _fourthCodeController = TextEditingController();

  void _handleTextChange() {
    String codeOne = _firstCodeController.text.trim();
    String codeTwo = _secondCodeController.text.trim();
    String codeThree = _thirdCodeController.text.trim();
    String codeFour = _fourthCodeController.text.trim();

    String fullCode = codeOne + codeTwo + codeThree + codeFour;
    widget.textChange(fullCode);
    print("FULL CODE: " + fullCode);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 32, horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
              child: TextFormField(
                decoration: AppInputDecorator.outlinedDecoration("*",
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 16, horizontal: 36)),
                controller: _firstCodeController,
                maxLength: 1,
                onChanged: (value) {
                  if (value.isNotEmpty) {
                    FocusScope.of(context).nextFocus();
                    _handleTextChange();
                  }
                },
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                keyboardType: TextInputType.number,
                style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
              child: TextFormField(
                controller: _secondCodeController,
                maxLength: 1,
                onChanged: (value) {
                  if (value.isNotEmpty) {
                    FocusScope.of(context).nextFocus();
                    _handleTextChange();
                  }
                },
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                keyboardType: TextInputType.number,
                style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
                decoration: AppInputDecorator.outlinedDecoration("*",
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 16, horizontal: 36)),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
              child: TextFormField(
                controller: _thirdCodeController,
                maxLength: 1,
                onChanged: (value) {
                  if (value.isNotEmpty) {
                    FocusScope.of(context).nextFocus();
                    _handleTextChange();
                  }
                },
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                keyboardType: TextInputType.number,
                style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
                decoration: AppInputDecorator.outlinedDecoration("*",
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 16, horizontal: 36)),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
              child: TextFormField(
                controller: _fourthCodeController,
                maxLength: 1,
                onChanged: (value) {
                  if (value.isNotEmpty) {
                    FocusScope.of(context).nextFocus();
                    _handleTextChange();
                  }
                },
                keyboardType: TextInputType.number,
                style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                decoration: AppInputDecorator.outlinedDecoration("*",
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 16, horizontal: 36)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
