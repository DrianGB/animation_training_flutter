import 'package:equatable/equatable.dart';

class ItemData extends Equatable{

  String title;
  String description;
  DateTime time;
  String image;

  ItemData(
    {
    required this.title,
    required this.description,
    required this.time,
    required this.image  
    }
  );

  @override
  // TODO: implement props
  List<Object?> get props => [];
}