import 'package:evenly/core/utiles/app_assets.dart';
import 'package:evenly/core/utiles/app_colors.dart';
import 'package:evenly/core/utiles/firebase/firebase_utils.dart';
import 'package:evenly/core/utiles/models/event.dart';
import 'package:evenly/l10n/app_localizations.dart';
import 'package:evenly/providers/event_provider.dart';
import 'package:evenly/providers/theme_provider.dart';
import 'package:evenly/ui/home_screen/tabs/add_event/widgets/custom_data_or_time.dart';
import 'package:evenly/ui/login/widgets/text_field.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../core/utiles/size_config.dart';
import '../../../../core/utiles/text_style.dart';
import '../../../../core/widgets/elevated_button_widget.dart';
import '../../widgets/tab_item.dart';

class AddEventScreen extends StatefulWidget {
  AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  List lightImages = [
    AppAssets.light_sport,

    AppAssets.home_ligh_image,
    AppAssets.light_meeting,
    AppAssets.light_book_club,
    AppAssets.light_exhibition,
  ];

  List darkImages = [
    AppAssets.dark_sport,

    AppAssets.dark_birthday,
    AppAssets.dark_meeting,
    AppAssets.dark_book_club,
    AppAssets.dark_exhibition,
  ];

  int currentIndex = 0;
  var imageEvent = '';
  var nameEvent = '';
  var titleEvent = '';
  var desEvent = '';
  DateTime? selectedDate;
  var formateDate = '';
  TimeOfDay? selectedTime;
  var formateTime = '';
  String? dateError;
  String? timeError;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late EventProvider eventProvider;

  @override
  Widget build(BuildContext context) {
    List<String> eventNameList = [
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birth_day,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.book_club,
      AppLocalizations.of(context)!.exhibition,
    ];
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
     eventProvider=Provider.of<EventProvider>(context);
    nameEvent = eventNameList[currentIndex];
    imageEvent = themeProvider.isDark
        ? darkImages[currentIndex]
        : lightImages[currentIndex];
    SizeConfig.init(context);
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(
            vertical: SizeConfig.screenHeight * .04,
            horizontal: SizeConfig.screenWidth * .04,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: .start,
                spacing: SizeConfig.screenHeight * .02,
                children: [
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          padding: EdgeInsets.only(
                            top: SizeConfig.screenHeight * .02,
                            bottom: SizeConfig.screenHeight * .02,
                            left: SizeConfig.screenWidth * .03,
                            right: SizeConfig.screenWidth * .01,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadiusGeometry.circular(16),
                            color: Colors.transparent,
                            border: Border.all(
                              color: themeProvider.isDark
                                  ? AppColors.blueTwoColor
                                  : AppColors.lightGreyColor,
                              width: 2,
                            ),
                          ),
                          child: Icon(
                            Icons.arrow_back_ios,
                            color: themeProvider.isDark
                                ? AppColors.whiteColor
                                : AppColors.blackColor,
                            size: 24,
                          ),
                        ),
                      ),
                      SizedBox(width: SizeConfig.screenWidth * .25),

                      Text(
                        AppLocalizations.of(context)!.add_event,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ],
                  ),
                  Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadiusGeometry.circular(16),
                    ),
                    child: Image.asset(imageEvent),
                  ),
                  SizedBox(
                    height: SizeConfig.screenHeight * .06,
                    child: ListView.separated(
                      // padding: EdgeInsets.symmetric(vertical: 10),
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            currentIndex = index;
                            setState(() {});
                          },
                          child: TabItem(
                            eventName: eventNameList[index],
                            isSelected: currentIndex == index,
                            selectedColor: Theme.of(context).cardColor,
                            unSelectedColor: Colors.transparent,
                            borderUnSelectedColor: themeProvider.isDark
                                ? Color(0xff001440)
                                : Colors.transparent,
                            borderSelectedColor: themeProvider.isDark
                                ? AppColors.blueTwoColor
                                : Colors.transparent,
                            selectTextStyle: AppTextStyle.semi16White,
                            unSelectTextStyle: Theme.of(
                              context,
                            ).textTheme.headlineMedium,
                          ),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(width: SizeConfig.screenWidth * .02);
                      },
                      itemCount: eventNameList.length,
                    ),
                  ),
                  Text(
                    AppLocalizations.of(context)!.title,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  CustomTextFormField(
                    hintText: AppLocalizations.of(context)!.event_title,
                    onChanged: (text) {
                      titleEvent = text;
                    },
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return 'should not be empty';
                      }
                      return null;
                    },
                  ),
                  Text(
                    AppLocalizations.of(context)!.description,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  CustomTextFormField(
                    hintText: AppLocalizations.of(context)!.event_description,
                    maxLines: 4,
                    onChanged: (text) {
                      desEvent = text;
                    },
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return 'should not be empty';
                      }
                      return null;
                    },
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CustomDataOrTime(
                        onPressed: addEventDate,
                        text: AppLocalizations.of(context)!.event_date,
                        icon: Icons.date_range,
                        dateOrTime: selectedDate == null
                            ? AppLocalizations.of(context)!.choose_date
                            : formateDate,
                      ),
                      if (dateError != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 5, left: 8),
                          child: Text(
                            dateError!,
                            style: TextStyle(color: Colors.red, fontSize: 12),
                          ),
                        ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CustomDataOrTime(
                        onPressed: addEventTime,
                        text: AppLocalizations.of(context)!.event_time,
                        icon: Icons.timelapse,
                        dateOrTime: selectedTime == null
                            ? AppLocalizations.of(context)!.choose_time
                            : formateTime,
                      ),
                      if (timeError != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 5, left: 8),
                          child: Text(
                            timeError!,
                            style: TextStyle(color: Colors.red, fontSize: 12),
                          ),
                        ),
                    ],
                  ),
                  ElevatedButtonWidget(
                    onPressed: () {
                      bool isFormValid = formKey.currentState!.validate();
                      bool isDateTimeValid = validateDateTime();

                      if (isFormValid && isDateTimeValid) {

                        Event event = Event(
                          title: titleEvent,
                          description: desEvent,
                          eventName: nameEvent,
                          eventImage: imageEvent,
                          eventDate: selectedDate!,
                          eventTime: formateTime,
                        );


                        FirebaseUtils.addEvent(event).timeout(
                          Duration(milliseconds: 500),
                        onTimeout: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text('Success'),
                              content: Text('Event added successfully'),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    Navigator.pop(context);
                                  },
                                  child: Text('OK'),
                                ),
                              ],
                            ),
                          );

                          print("success");

                        },
                        );
                      }

                    },
                    backGroundColor: themeProvider.isDark
                        ? Color(0xff457AED)
                        : Color(0xff0E3A99),
                    foregroundColor: Colors.white,
                    child: Text(
                      AppLocalizations.of(context)!.add_event,
                      style: AppTextStyle.semi20Weight,
                    ),
                  ),
                  SizedBox(height: SizeConfig.screenHeight * 02),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void addEventDate() async {
    var chooseDate = await showDatePicker(

      context: context,
      firstDate: DateTime.now(),
      initialDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );

    selectedDate = chooseDate;
    if (selectedDate != null) {
      setState(() {
        formateDate = DateFormat("d MMM yyyy").format(selectedDate!);
      });
    }
  }

  void addEventTime() async {
    var chooseTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    selectedTime = chooseTime;
    if (selectedTime != null) {
      setState(() {
        formateTime = selectedTime!.format(context);
      });
    }
  }
  bool validateDateTime() {
    bool isValid = true;

    if (selectedDate == null) {
      dateError = 'Please choose a date';
      isValid = false;
    } else {
      dateError = null;
    }

    if (selectedTime == null) {
      timeError = 'Please choose a time';
      isValid = false;
    } else {
      timeError = null;
    }

    setState(() {});
    return isValid;
  }
  @override
  void dispose() {
    // TODO: implement dispose
    eventProvider.getData();
    super.dispose();
  }
}
