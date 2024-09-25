import 'package:flutter/material.dart';
class ReusablePaddedMaterialButton extends StatelessWidget {
  const ReusablePaddedMaterialButton(
      {super.key,
        required this.buttonColor,
        required this.buttonText,
        required this.onPress});

  final Color buttonColor;
  final String buttonText;
  final VoidCallback onPress;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Material(
        // if u remove this u will realise a much predesigning (the material desing theme blueprint)it is giving
        // ++ material button does not have a direct method to change the border radius u can either change it by making it a child of container shaped desired
        elevation: 5.0,
        color: buttonColor,
        borderRadius: BorderRadius.circular(30.0),

        child: MaterialButton(
          onPressed: onPress,
          minWidth: 200.0,
          height: 42.0,
          child: Text(
            buttonText, style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
