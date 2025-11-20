import 'package:flutter/material.dart';
import 'package:islami/models/sura_model.dart';
import 'package:islami/widgets/colors.dart';

class MostRecently extends StatelessWidget {
  final int number;
   const MostRecently({super.key, required this.number});
  @override
  Widget build(BuildContext context) {
    var sura = allSuras[number - 1];
    return Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.only(right: 10),
      height: 100,
      width: 300,
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 100,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sura.enName,

                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 10),
                Text(
                  sura.arName,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  '${sura.numAyat} verses',
                  style: TextStyle(color: Colors.black, fontSize: 14),
                ),
              ],
            ),
          ),
          Spacer(),
          Image.asset('assets/images/most_recent.png', fit: BoxFit.fill),
        ],
      ),
    );
  }
}
