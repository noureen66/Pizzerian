//customized widget
import 'package:flutter/material.dart';

Widget buildCard(String imagePath, String title) {
    return Container(
      width: 110,
      height: 120,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(imagePath, width: 60, height: 60, fit: BoxFit.cover),
          SizedBox(height: 5),
          Text(title),
        ],
      ),
    );
  }