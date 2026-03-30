class Event {
  static const String collectionName='Event';
  String id;
  String title;
  String description;
  String eventName;
  String eventImage;
  DateTime eventDate;
  String eventTime;
  bool isFavourite;

  Event({
    this.id='',
   required this.title,
    required this.description,
    required this.eventName,
    required this.eventImage,
    required  this.eventDate,
    required this.eventTime,
    this.isFavourite=false,
  });
  //fromJson
  Event.fromJson(Map<String ,dynamic>data):this(

    id: data['id'],
    title: data['title'],
    description: data['description'],
    eventName: data['eventName'],
    eventDate: DateTime.fromMicrosecondsSinceEpoch(data['eventDate']),
    eventTime: data['eventTime'],
    eventImage: data['eventImage'],
    isFavourite: data['isFavourite'],
  );

  // toJson
Map<String ,dynamic>toJson(){
  return {
    "id":id,
    "title":title,
    "description":description,
    "eventName":eventName,
    "eventDate":eventDate.microsecondsSinceEpoch,
    "eventTime":eventTime,
    "eventImage":eventImage,
    "isFavourite":isFavourite,

  };
}

}
