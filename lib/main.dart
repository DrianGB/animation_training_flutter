import 'package:animation_training/data/model/itemData.dart';
import 'package:animation_training/presentation/pages/Detail.dart';
import 'package:animation_training/presentation/pages/Home.dart';
import 'package:animation_training/presentation/pages/Splash.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: "/",
      routes: {
        "/": (context) {
          return Splash();
        },
        "/Detail": (context){
          Object argument = ModalRoute.of(context)?.settings.arguments ?? Object();

          ItemData item = (argument is ItemData) ? argument : ItemData(title:"",description:"",image:"",time:DateTime.now());

          return Detail(item);
        }
      },
      onGenerateRoute: (settings){
        if(settings.name == "/Home"){
          return PageRouteBuilder(
            transitionDuration: Duration(seconds: 1),
            reverseTransitionDuration: Duration(seconds: 1),
            pageBuilder: (context, animation, secondaryAnimation) => Home(),
          );
        }
        return null;
      },
    );
  }
}