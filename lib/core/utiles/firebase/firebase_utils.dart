import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evenly/core/utiles/models/event.dart';

class FirebaseUtils {

  static CollectionReference<Event> getEventCollection(){
  return  FirebaseFirestore.instance.collection(Event.collectionName).withConverter<Event>(
      fromFirestore: (snapshot, _) => Event.fromJson(snapshot.data()!),
      toFirestore: (event, _) => event.toJson(),
    );
  }
  static Future<void> addEvent    (Event event){
   var collection= getEventCollection();
  var doc= collection.doc();
  event.id=doc.id;
  return doc.set(event);


  }
  static void removeEvent (){}
  static void updateEvent (){}


}