import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:twogeda/constants/app_constants.dart';
import 'package:twogeda/screens/commerce/presentation/commerce/commerce.dart';
import 'package:twogeda/screens/profile/presentation/commerce_screen/commerce_screen.dart';

class SetAvailibility extends StatefulWidget {
  const SetAvailibility({super.key});

  @override
  State<SetAvailibility> createState() => _SetAvailibilityState();
}

class _SetAvailibilityState extends State<SetAvailibility> {
  Map<String, bool> daysSelected = {
    'Mon': false,
    'Tue': true,
    'Wed': true,
    'Thur': true,
    'Fri': true,
    'Sat': true,
    'Sun': false,
  };

  Map<String, TimeOfDay> startTimes = {
    'Mon': const TimeOfDay(hour: 8, minute: 0),
    'Tue': const TimeOfDay(hour: 8, minute: 0),
    'Wed': const TimeOfDay(hour: 8, minute: 0),
    'Thur': const TimeOfDay(hour: 8, minute: 0),
    'Fri': const TimeOfDay(hour: 8, minute: 0),
    'Sat': const TimeOfDay(hour: 8, minute: 0),
    'Sun': const TimeOfDay(hour: 8, minute: 0),
  };

  Map<String, TimeOfDay> endTimes = {
    'Mon': const TimeOfDay(hour: 20, minute: 0),
    'Tue': const TimeOfDay(hour: 20, minute: 0),
    'Wed': const TimeOfDay(hour: 20, minute: 0),
    'Thur': const TimeOfDay(hour: 20, minute: 0),
    'Fri': const TimeOfDay(hour: 20, minute: 0),
    'Sat': const TimeOfDay(hour: 20, minute: 0),
    'Sun': const TimeOfDay(hour: 20, minute: 0),
  };
  bool? alwaysAvailable = false;
  void setAlwayAvailble() {
    setState(() {
      alwaysAvailable = !alwaysAvailable!;
    });
  }

  Future<void> _selectTime(
      BuildContext context, bool isStart, String day) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: isStart ? startTimes[day]! : endTimes[day]!,
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          startTimes[day] = picked;
        } else {
          endTimes[day] = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Set Availability"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        surfaceTintColor: Colors.white,
        shadowColor: Colors.grey,
        elevation: 1.0,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset("assets/2geda-purple.png"),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          const Row(
            children: [
              Text(
                "Set Business avialablilty",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Row(
            children: [
              const Text(
                "Always available",
                style: TextStyle(color: Colors.grey),
              ),
              Checkbox(
                  value: alwaysAvailable,
                  activeColor: Colors.blue,
                  onChanged: (bool? value) {
                    setAlwayAvailble();
                  }),
            ],
          ),
          SizedBox(
              height: size.height * .6,
              width: size.width * .9,
              child: !alwaysAvailable!
                  ? ListView.builder(
                      itemCount: daysSelected.keys.length,
                      itemBuilder: (context, index) {
                        String day = daysSelected.keys.elementAt(index);
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              splashFactory: NoSplash.splashFactory,
                              onTap: () {
                                setState(() {
                                  daysSelected[day] = !daysSelected[day]!;
                                });
                              },
                              child: Stack(
                                children: [
                                  SizedBox(
                                    width: 90,
                                    height: 40,
                                    // child: Container(
                                    //   color: ,
                                    // )
                                    child: FittedBox(
                                      fit: BoxFit.fill,
                                      child: Switch(
                                        activeColor: Colors.grey.shade100,
                                        activeTrackColor: Colors.blue.shade900,
                                        inactiveTrackColor:
                                            Colors.grey.shade100,
                                        inactiveThumbColor:
                                            Colors.grey.shade500,
                                        value: daysSelected[day]!,
                                        onChanged: (bool value) {
                                          setState(() {
                                            daysSelected[day] = value;
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                  daysSelected[day]!
                                      ? Positioned(
                                          left: 10,
                                          top: 12,
                                          child: Text(
                                            day,
                                            style: const TextStyle(
                                                color: Colors.white),
                                          ),
                                        )
                                      : Positioned(
                                          right: 10,
                                          top: 12,
                                          child: Text(
                                            day,
                                            style: const TextStyle(
                                                color: Colors.grey),
                                          ),
                                        ),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () => _selectTime(context, true, day),
                              child: Container(
                                width: 70,
                                height: 25,
                                decoration:
                                    BoxDecoration(border: Border.all(width: 1)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      startTimes[day]!.format(context),
                                      style:
                                          const TextStyle(color: Colors.grey),
                                    ),
                                    const SizedBox(
                                      height: 25,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.arrow_drop_up,
                                            size: 11,
                                          ),
                                          Icon(
                                            Icons.arrow_drop_down,
                                            size: 12,
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                            const Text("To"),
                            GestureDetector(
                              onTap: () => _selectTime(context, true, day),
                              child: Container(
                                width: 70,
                                height: 25,
                                decoration:
                                    BoxDecoration(border: Border.all(width: 1)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      endTimes[day]!.format(context),
                                      style:
                                          const TextStyle(color: Colors.grey),
                                    ),
                                    const SizedBox(
                                      height: 25,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.arrow_drop_up,
                                            size: 11,
                                          ),
                                          Icon(
                                            Icons.arrow_drop_down,
                                            size: 12,
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      })
                  : Container()),
          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute<void>(
                  builder: (BuildContext context) =>
                      const CommerceDirectoryScreen(
                    selectedtab: 1,
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
                fixedSize: Size(size.width * .8, size.width * .09),
                textStyle: const TextStyle(color: Colors.white)),
            child:
                const Text('Continue', style: TextStyle(color: Colors.white)),
          ),
        ]),
      ),
    );
  }
}
