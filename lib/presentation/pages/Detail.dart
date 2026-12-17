import 'package:animation_training/data/model/itemData.dart';
import 'package:animation_training/presentation/pages/Home.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Detail extends StatefulWidget {

  ItemData item;

  Detail(
    this.item,
    {super.key}
  );


  @override
  State<Detail> createState() => _DetailState(this.item);
}

class _DetailState extends State<Detail> {

  ItemData item;

  _DetailState(this.item);

  final CarouselSliderController _controllerCarousel = CarouselSliderController();

  int _currentIndex = 0;
  

  @override
  Widget build(BuildContext context) {
    var heightScreen = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(icon : Icon(Icons.arrow_back,color: Colors.white), onPressed: () => Navigator.pop(context)),
    ),
    extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Align(
            alignment: AlignmentGeometry.topStart,
            child: ShaderMask(
              shaderCallback: (Rect bound){
                return LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black,
                    Colors.black,
                    Colors.transparent,
                  ],
                  stops: [0.00,0.7,1]
                ).createShader(bound);
              },
              blendMode: BlendMode.dstIn,
              child: Hero(
                tag: item.image,
                child: Image.asset(
                  item.image,
                  height: heightScreen * 0.4,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  cacheHeight: (heightScreen * 0.4).ceil(),
                ),
              ),
            ),
          ),
          Positioned(
            top: heightScreen * 0.42,
            left: 0,
            right: 0, // ini seperti box harus ada left dan right agar box nya bisa 
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 5,left: 5),
                  child: ListTile(
                    title: Text(item.title,style: TextStyle(color: Colors.amber,fontSize: 13,fontWeight: FontWeight.bold)),
                    subtitle: Text(item.description,style: TextStyle(fontSize: 16)),
                    trailing: Icon(
                      Icons.favorite,
                      color: Colors.grey
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 30),
                  child: Text(DateFormat.yMMMd().format(item.time), style: TextStyle(fontSize: 12),textAlign: TextAlign.start,),
                ),
                SizedBox(height: 20),
                CarouselSlider.builder(
                  carouselController: _controllerCarousel,
                  itemCount: Home.listData.length,
                  options: CarouselOptions(
                    height: 150,
                    enableInfiniteScroll: false,
                    enlargeCenterPage: true,
                    // pageSnapping: false,
                    onPageChanged: (index, reason){
                      _currentIndex = index;
                      setState((){});
                    }
                  ),
                  itemBuilder: (context, index, realIndex){
                    return Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          width: double.infinity,
                          Home.listData[index].image,fit: BoxFit.cover,
                          cacheHeight: 300,
                          cacheWidth: 300,
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  child: Center(
                    child: AnimatedSmoothIndicator(
                      activeIndex: _currentIndex,
                      count: Home.listData.length,
                      effect: SlideEffect(
                        dotHeight: 10,
                        dotWidth: 10
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                        padding: EdgeInsetsGeometry.all(4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5)
                        )
                      ),
                      onPressed: (){_controllerCarousel.previousPage(duration: Duration(milliseconds: 500));},
                      child: Icon(Icons.arrow_back,color: Colors.white,)
                    ),
                    SizedBox(width: 15),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                        padding: EdgeInsetsGeometry.all(4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5)
                        )
                      ),
                      onPressed: (){_controllerCarousel.nextPage(duration: Duration(milliseconds: 500));},
                      child: Icon(Icons.arrow_forward,color: Colors.white,)
                    )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}