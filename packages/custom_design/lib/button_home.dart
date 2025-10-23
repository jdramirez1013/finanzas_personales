import 'package:flutter/material.dart';

import 'custom_text.dart';

class ButtonHome extends StatelessWidget {
  ButtonHome(this.label, this.colors, this.iconData, this.onTap, {super.key});

  Function onTap;
  String label;
  List<Color> colors;
  IconData iconData;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onTap();
      },
      child: Card(
        child: Container(
          height: 80,
          width: 180,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              colors: colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            mainAxisSize: MainAxisSize.max,
            children: [
              Icon(iconData, color: Colors.white),
              CustomText.subtitle(label, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
