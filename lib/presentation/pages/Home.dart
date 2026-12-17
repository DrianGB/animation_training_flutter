import 'package:animation_training/data/model/itemData.dart';
import 'package:animation_training/presentation/widget/ItemDataList.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:material_ui/material_ui.dart';

class Home extends StatelessWidget {
  new({super.key});

  static List<ItemData> listData = [
    ItemData(title: "Beach Time", description: "How To Sea The Beach",time: DateTime.now(),image: "assets/images/photo_1.jpg"),
    ItemData(title: "Sahara Time", description: "How To Sahara Time",time: DateTime.now(),image: "assets/images/photo_2.jpg"),
    ItemData(title: "Beach Time", description: "How To Eat Manggo",time: DateTime.now(),image: "assets/images/photo_3.jpg"),
    ItemData(title: "Hollyday Time", description: "How To See Rem",time: DateTime.now(),image: "assets/images/photo_4.jpg"),
    ItemData(title: "Trip Time", description: "How To Emilia Smile",time: DateTime.now(),image: "assets/images/photo_5.jpg"),
    ItemData(title: "Walk Time", description: "How To Love My Self",time: DateTime.now(),image: "assets/images/photo_6.jpg"),
  ];

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        title: Text("Vacation",style: TextStyle(color:Colors.white,fontWeight: FontWeight.bold)),
        actions: [
          Hero(
            tag: "splash",
            curve: Curves.linear,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Text("Animation",style: TextStyle(color: Colors.amber,fontSize: 24, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Opacity(
            opacity: 0.9,
            child: ShaderMask(
              shaderCallback: (Rect bound){
                return const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black,
                      Colors.black,
                      Colors.transparent,
                    ],
                    stops: [0.00,0.75,1]
                ).createShader(bound);
              },
              blendMode: BlendMode.dstIn,
              child: Image.asset(
                "assets/images/init.jpg",
                fit: BoxFit.cover,
                width: double.infinity,
                height: MediaQuery.of(context).size.height * 0.4
              ),
            ),
          ),
          Align(
            alignment: AlignmentGeometry.center,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.42),
                child: ListView.builder(
                    padding: const EdgeInsetsGeometry.only(right: 5,left: 5, top: 10,bottom: 10),
                    itemCount: 6,
                    itemBuilder: (context,index){
                      return ItemDataList(
                        context,
                        listData[index],
                      );
                    },
                ),
              ),
            ),
          ),
        ],
      )
    );
  }
}