import 'package:flutter/material.dart';
import 'package:islami/models/sura_model.dart';

Widget quran_item(int suraNumber) {
  SuraModel suraModel = allSuras[suraNumber - 1];

  return ListTile(
    leading: Stack(
      alignment: Alignment.center,
      children: [
        Image.asset(
          'assets/images/sur_number_frame.png',
          height: 52,
          width: 52,
        ),
        Text(
          suraNumber.toString(),
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
    title: Text(
      suraModel.enName,
      style: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    subtitle: Text(
      '${suraModel.numAyat} verses',
      style: TextStyle(color: Colors.white, fontSize: 14),
    ),
    trailing: Text(
      suraModel.arName,
      style: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
