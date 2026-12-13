import 'package:flutter/material.dart';

import '../../themes/event_model.dart' show EventModel, TimeOfDayData;
import 'edit_event_screen.dart';

class EventDetailsScreen extends StatefulWidget {
  const EventDetailsScreen({super.key});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  final Color mainColor = const Color(0xff153FA0);

  EventModel event = EventModel(
    category: 'Sport',
    title: 'We’re going to play football',
    description:
        'Lorem ipsum dolor sit amet consectetur. '
        'Vulputate eleifend suscipit eget neque senectus a. '
        'Nulla at non malesuada odio duis lectus amet nisi sit. '
        'Risus hac enim maecenas auctor et. At cras massa diam '
        'porta facilisi lacus purus. Iaculis eget quis ut amet.',
    date: DateTime(2027, 1, 21),
    time: TimeOfDayData(hour: 12, minute: 12),
  );

  String formatDate(DateTime date) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${date.day} ${months[date.month - 1]}';
  }

  String formatTime(TimeOfDayData time) {
    int hour = time.hour;

    if (hour == 0) {
      hour = 12;
    } else if (hour > 12) {
      hour = hour - 12;
    }

    String minute = time.minute.toString().padLeft(2, '0');

    String period = 'AM';

    if (time.hour >= 12) {
      period = 'PM';
    }

    return '$hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F5FC),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [
              // App Bar
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back_ios, color: mainColor),
                  ),

                  const Spacer(),

                  const Text(
                    'Event details',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),

                  const Spacer(),

                  IconButton(
                    onPressed: () async {
                      EventModel? updatedEvent = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return EditEventScreen(event: event);
                          },
                        ),
                      );

                      if (updatedEvent != null) {
                        setState(() {
                          event = updatedEvent;
                        });
                      }
                    },
                    icon: Icon(Icons.edit_outlined, color: mainColor),
                  ),

                  IconButton(
                    onPressed: () {
                      // Delete event
                    },
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              //  Img
              Container(
                height: 180,
                width: double.infinity,

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),

                child: Image.asset(
                  event.category == 'Sport'
                      ? 'asssets/photos/Sport.png'
                      : event.category == 'Book club'
                      ? 'asssets/photos/Book Club.png'
                      : 'asssets/photos/Birthday.png',
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 16),

              // title
              Align(
                alignment: Alignment.centerLeft,

                child: Text(
                  event.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),

                child: Row(
                  children: [
                    Icon(Icons.calendar_month, color: mainColor, size: 25),

                    const SizedBox(width: 12),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          formatDate(event.date),
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          formatTime(event.time),
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Description
              const Align(
                alignment: Alignment.centerLeft,

                child: Text(
                  'Description',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),

              const SizedBox(height: 8),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),

                child: Text(
                  event.description,
                  style: const TextStyle(fontSize: 13, height: 1.6),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
