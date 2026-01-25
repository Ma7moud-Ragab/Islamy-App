import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/models/hadeth_model.dart';
import 'package:islami/widgets/colors.dart';

class HadethScreen extends StatefulWidget {
  const HadethScreen({super.key});

  @override
  State<HadethScreen> createState() => _HadethScreenState();
}

class _HadethScreenState extends State<HadethScreen> {
  List<HadethModel> ahadeth = [];

  void loadAhadeth() async {
    ahadeth = await loadAllAhadeth();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadAhadeth();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset('assets/images/background_hadeth.png', fit: BoxFit.fill),
        Padding(
          padding: EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image(image: AssetImage('assets/images/islami.png')),
                ),
                SizedBox(height: 20),
                CarouselSlider(
                  options: CarouselOptions(
                    height: 550,
                    aspectRatio: 16 / 9,
                    viewportFraction: 0.7,
                    initialPage: 0,
                    enableInfiniteScroll: true,
                    reverse: false,
                    enlargeCenterPage: true,
                    enlargeFactor: 0.2,
                    scrollDirection: Axis.horizontal,
                  ),
            
                  items: ahadeth.isEmpty
                      ? []
                      : ahadeth.map((hadeth) {
                          return Builder(
                            builder: (BuildContext context) {
                              return Container(
                                width: MediaQuery.of(context).size.width,
                                margin: EdgeInsets.symmetric(horizontal: 5.0),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryColor,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(10.0),
                                  child: Stack(
                                    children: [
                                      Column(
                                        children: [
                                          SizedBox(height: 50),
                                          Image.asset(
                                            'assets/images/HadithCardBackGround.png',
                                            fit: BoxFit.fill,
                                            height: 400,
                                          ),
                                        ],
                                      ),
                                      Positioned(
                                        left: 0,
                                        right: 0,
                                        bottom: 0,
                                        child: Image.asset(
                                          'assets/images/mosque.png',
                                          height: 50,
            
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Image.asset(
                                            'assets/images/left_corner.png',
                                            color: Colors.black,
                                            scale: 1.5,
                                          ),
                                          Spacer(),
                                          Image.asset(
                                            'assets/images/right_corner.png',
                                            color: Colors.black,
                                            scale: 1.5,
                                          ),
                                        ],
                                      ),
            
                                      Column(
                                        children: [
                                          SizedBox(height: 20),
                                          Text(
                                            hadeth.title,
                                            style: TextStyle(
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black,
                                            ),
                                          ),
                                          SizedBox(height: 10),
                                          Expanded(
                                            child: SingleChildScrollView(
                                              child: Text(
                                                hadeth.content,
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        }).toList(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

Future<List<HadethModel>> loadAllAhadeth() async {
  List<HadethModel> hadeths = [];
  for (int i = 1; i <= 50; i++) {
    String data = await rootBundle.loadString('assets/Hadeth/h$i.txt');
    List<String> lines = data.split('\n');
    String title = lines[0];
    String content = lines.sublist(1).join('\n');
    hadeths.add(HadethModel(title: title, content: content));
  }
  return hadeths;
}
