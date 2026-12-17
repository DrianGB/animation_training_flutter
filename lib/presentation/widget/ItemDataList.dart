import 'package:animation_training/data/model/itemData.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

Widget ItemDataList( BuildContext context,ItemData data){
  return ListTile(
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Hero(tag: data.image,child: Image.asset(data.image,height: 60,width: 80,fit: BoxFit.cover,cacheHeight: 100,cacheWidth: 100,)),
      ),
      title: Text(data.title,style: TextStyle(color: Colors.amber,fontSize: 14,fontWeight: FontWeight.bold)),
      subtitle: Text(data.description,style: TextStyle(fontSize: 16)),
      trailing: Text(DateFormat.yMMMd().format(data.time),textAlign: TextAlign.center,),
      onTap: (){
        Navigator.pushNamed(context, "/Detail",arguments: data);
      },
    );
}