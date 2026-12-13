import 'package:flutter/material.dart';

import '../../themes/event_model.dart';

class EditEventScreen extends StatefulWidget {
  final EventModel event;

  const EditEventScreen({super.key, required this.event});

  @override
  State<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  Color mainColor = const Color(0xff153FA0);

  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  DateTime selectedDate = DateTime.now();

  late TimeOfDayData selectedTime;

  String selectedCategory = 'Sport';

  List<String> categories = ['Book club', 'Sport', 'Birthday'];

  @override
  void initState() {
    super.initState();

    titleController.text = widget.event.title;
    descriptionController.text = widget.event.description;

    selectedDate = widget.event.date;
    selectedTime = widget.event.time;
    selectedCategory = widget.event.category;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F5FC),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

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
                    'Edit event',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),

                  const Spacer(),

                  const SizedBox(width: 40),
                ],
              ),

              const SizedBox(height: 12),


              Container(
                height: 130,
                width: double.infinity,

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),

                child: Image.asset(
                  selectedCategory == 'Sport'
                      ? 'asssets/photos/Sport.png'
                      : selectedCategory == 'Book club'
                      ? 'asssets/photos/Book Club.png'
                      : 'asssets/photos/Birthday.png',
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 12),


              SizedBox(
                height: 42,

                child: ListView(
                  scrollDirection: Axis.horizontal,

                  children: [
                    for (int i = 0; i < categories.length; i++)
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedCategory = categories[i];
                          });
                        },

                        child: Container(
                          margin: const EdgeInsets.only(right: 8),

                          padding: const EdgeInsets.symmetric(horizontal: 12),

                          decoration: BoxDecoration(
                            color: selectedCategory == categories[i]
                                ? mainColor
                                : Colors.white,

                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: Row(
                            children: [
                              Image.asset(
                                categories[i] == 'Sport'
                                    ? 'asssets/photos/Sport.png'
                                    : categories[i] == 'Book club'
                                    ? 'asssets/photos/Book Club.png'
                                    : 'asssets/photos/Birthday.png',
                                width: 24,
                                height: 24,
                                fit: BoxFit.contain,
                              ),

                              const SizedBox(width: 6),

                              Text(
                                categories[i],
                                style: TextStyle(
                                  color: selectedCategory == categories[i]
                                      ? Colors.white
                                      : mainColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 14),


              const Text(
                'Title',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),

              const SizedBox(height: 6),

              TextField(
                controller: titleController,

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: 'Enter event title',

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 14),


              const Text(
                'Description',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),

              const SizedBox(height: 6),

              TextField(
                controller: descriptionController,
                maxLines: 5,

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: 'Enter description',

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 14),

              InkWell(
                onTap: () async {
                  DateTime? date = await showDatePicker(
                    context: context,
                    initialDate: selectedDate,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2035),
                  );

                  if (date != null) {
                    setState(() {
                      selectedDate = date;
                    });
                  }
                },

                child: Row(
                  children: [
                    Icon(Icons.calendar_month, color: mainColor),

                    const SizedBox(width: 10),

                    const Text('Event Date'),

                    const Spacer(),

                    Text(
                      '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                      style: TextStyle(
                        color: mainColor,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),


              InkWell(
                onTap: () async {
                  TimeOfDay? time = await showTimePicker(
                    context: context,

                    initialTime: TimeOfDay(
                      hour: selectedTime.hour,
                      minute: selectedTime.minute,
                    ),
                  );

                  if (time != null) {
                    setState(() {
                      selectedTime = TimeOfDayData(
                        hour: time.hour,
                        minute: time.minute,
                      );
                    });
                  }
                },

                child: Row(
                  children: [
                    Icon(Icons.access_time, color: mainColor),

                    const SizedBox(width: 10),

                    const Text('Event Time'),

                    const Spacer(),

                    Text(
                      '${selectedTime.hour}:${selectedTime.minute.toString().padLeft(2, '0')}',
                      style: TextStyle(
                        color: mainColor,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),


              SizedBox(
                width: double.infinity,
                height: 52,

                child: ElevatedButton(
                  onPressed: () {
                    EventModel newEvent = EventModel(
                      category: selectedCategory,
                      title: titleController.text,
                      description: descriptionController.text,
                      date: selectedDate,
                      time: selectedTime,
                    );

                    Navigator.pop(context, newEvent);
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainColor,
                    foregroundColor: Colors.white,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  child: const Text(
                    'Update event',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }
}
