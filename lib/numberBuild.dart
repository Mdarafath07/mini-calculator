import 'package:flutter/material.dart';
class numberBuild extends StatelessWidget {
  String number;
  Color ? bgcolor;
  Color ? textColor;
  final VoidCallback onClick;
 numberBuild({
    super.key, required this.onClick,
    this.bgcolor,
    required this.number,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(10.10),
        child: ElevatedButton(

            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.all(20),
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              backgroundColor: bgcolor?? Colors.white,
            ),

            onPressed: onClick, child: Text(
          number,
          style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w700,
          color: textColor ?? Colors.black,
        ),)),
      ),
    );
  }
}