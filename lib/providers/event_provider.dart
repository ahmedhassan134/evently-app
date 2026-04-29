import 'package:flutter/material.dart';

import '../core/utiles/firebase/firebase_utils.dart';
import '../core/utiles/models/event.dart';

class EventProvider extends ChangeNotifier {
  List<Event>evenList=[];
  void getData()async{
    var data=await FirebaseUtils.getEventCollection().get();
    evenList=data.docs.map((e) =>e.data() ,).toList();
  notifyListeners();
  }
}