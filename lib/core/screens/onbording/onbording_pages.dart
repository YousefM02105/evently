
import 'package:evently/core/themes/onbording_model.dart';
import 'package:flutter/material.dart';
import '../../themes/appcolors.dart';
import '../event/event_details_screen.dart';

class OnbordingPages extends StatefulWidget {
  const OnbordingPages({super.key});

  @override
  State<OnbordingPages> createState() => _OnbordingPagesState();
}

class _OnbordingPagesState extends State<OnbordingPages> {
  PageController _PageController = PageController();

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(
                height: 50,
                child: Center(
                  child: Image.asset(
                    'asssets/photos/Evently.png',
                    width: 142,
                  ),
                ),
              ),

              Expanded(
                child: PageView.builder(
                  controller: _PageController,
                  itemCount: onbordingmodel.onbordingpages.length,

                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },

                  itemBuilder: (context, index) {
                    final Onbordingmodel =
                    onbordingmodel.onbordingpages[index];

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),

                        Expanded(
                          flex: 5,
                          child: Image.asset(
                            Onbordingmodel.imge,
                            width: double.infinity,
                            fit: BoxFit.contain,
                          ),
                        ),

                        const SizedBox(height: 16),

                        Text(
                          Onbordingmodel.title,
                          style: TextStyle(
                            color: Appcolors.maintetx,
                            fontWeight: FontWeight.w600,
                            fontSize: 20,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Expanded(
                          flex: 3,
                          child: Text(
                            Onbordingmodel.description ?? '',
                            style: TextStyle(
                              color: Appcolors.sectetx,
                              fontSize: 16,
                              height: 1.4,
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              if (currentIndex <
                                  onbordingmodel.onbordingpages.length - 1) {
                                _PageController.nextPage(
                                  duration: const Duration(
                                      milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              } else {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                    const EventDetailsScreen(),
                                  ),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Appcolors.maincolor,
                            ),
                            child: Text(
                              currentIndex ==
                                  onbordingmodel.onbordingpages.length - 1
                                  ? 'Finish'
                                  : 'Next',
                              style: const TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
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
    _PageController.dispose();
    super.dispose();
  }
}
