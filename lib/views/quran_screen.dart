import 'package:flutter/material.dart';
import 'package:islami/models/sura_model.dart';
import 'package:islami/widgets/colors.dart';
import 'package:islami/widgets/most_recently.dart';
import 'package:islami/widgets/quran_item.dart';

class QuranScreen extends StatefulWidget {
  const QuranScreen({super.key});

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  String query = "";

  List<MostRecently> mostRecently = [
    MostRecently(number: 1),
    MostRecently(number: 70),
    MostRecently(number: 9),
    MostRecently(number: 56),
    MostRecently(number: 98),
  ];
  @override
  Widget build(BuildContext context) {
    List<SuraModel> filteredSuras = allSuras.where((sura) {
      return sura.arName.toLowerCase().contains(query.toLowerCase()) ||
          sura.enName.toLowerCase().contains(query.toLowerCase());
    }).toList();
    return Scaffold(
      resizeToAvoidBottomInset: false,
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/Background.png',
              fit: BoxFit.fill,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image(image: AssetImage('assets/images/islami.png')),
                ),
                TextField(
                  onChanged: (value) {
                    setState(() {
                      query = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Sura Name',
                    hintStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Image.asset('assets/images/search.png'),
                    ),
                    fillColor: Colors.white.withOpacity(0.1),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: AppColors.primaryColor,
                        width: 2,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: AppColors.primaryColor,
                        width: 2.5,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  'Most Recently',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: 150,
                  width: double.infinity,
                  child: ListView.builder(
                    itemCount: mostRecently.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return mostRecently[index];
                    },
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  'Suras List',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Expanded(
                  child: ListView.builder(
                    itemCount: filteredSuras.length,

                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      SuraModel sura = filteredSuras[index];
                      // int suraIndex = allSuras.indexOf(sura);
                      return Column(
                        children: [
                          quran_item(allSuras.indexOf(sura) + 1),
                          Divider(
                            color: Colors.white,
                            thickness: 1,
                            indent: 70,
                            endIndent: 70,
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
