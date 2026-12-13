class EventModel {
  String category;
  String title;
  String description;
  DateTime date;
  TimeOfDayData time;

  EventModel({
    required this.category,
    required this.title,
    required this.description,
    required this.date,
    required this.time,
  });
}

class TimeOfDayData {
  int hour;
  int minute;

  TimeOfDayData({
    required this.hour,
    required this.minute,
  });
}