import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class Splash extends StatefulWidget {
  const new({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {

  var _opacity = 1.00;
  var _color = Colors.orange;
  var _align = AlignmentGeometry.topCenter;
  var _scale = 1.00;
  var _opacity2 = 0.00;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp){
        Future.delayed(Duration(milliseconds: 200),(){
          if(!mounted) return;

          _opacity = 1;
          _align = AlignmentGeometry.center;

          setState((){});

          Future.delayed(Duration(seconds: 2),(){
            if(!mounted) return;

            _scale = 20;

            setState((){});

            Future.delayed(Duration(milliseconds: 1200),(){
              if(!mounted) return;

              _opacity2 = 1.00;

              setState((){});
              Future.delayed(Duration(seconds: 2),(){
                Navigator.pushReplacementNamed(context, "/Home");
              });
            });
          });
        });
    });


  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: Stack(
          children: [
            AnimatedAlign(
              duration: Duration(seconds: 2),
              curve: Curves.bounceOut,
              alignment: _align,
              child: AnimatedOpacity(
                duration: Duration(seconds: 1),
                opacity: _opacity,
                child: AnimatedScale(
                  duration: Duration(seconds: 1),
                  scale: _scale,
                  child: AnimatedContainer(
                    duration: Duration(seconds: 2),
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: _color,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              )
            ),
            Align(
              alignment: AlignmentGeometry.topCenter,
              child: AnimatedOpacity(
                duration: Duration(seconds: 1),
                opacity: _opacity2,
                child: Hero(
                  tag: "splash",
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Animation",style: TextStyle(color: Colors.white,fontSize: 24, fontWeight: FontWeight.bold)),
                      SizedBox(height: 30),
                      SpinKitWave(color: Colors.white, size: 40,)
                    ],
                  ),
                ),
              ),
            )
          ]
        )
      ),
    );
  }
}