import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:system_datetime_settings/system_datetime_settings.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool initialized = false;

  @override
  void initState() {
    //init();
    // TODO: implement initState
    super.initState();
  }

  // void init() async {
  //   await SystemDatetimeSettings.instance.initializeTrueTime();
  //   initialized = true;
  //   setState(() {
  //
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Plugin example app')),
        body: !initialized
            ? Center(child: CircularProgressIndicator())
            : Center(
                child: Column(
                  spacing: 40,
                  children: [
                    FutureBuilder(
                      future: SystemDatetimeSettings.instance
                          .isAutomaticTimeEnabled(),
                      builder: (_, value) {
                        if (value.connectionState == ConnectionState.waiting) {
                          return SizedBox(
                            height: 40,
                            width: 40,
                            child: CircularProgressIndicator(),
                          );
                        }
                        if (value.data == null) {
                          return Text("Failed to detect setting");
                        } else if (value.data!) {
                          return Column(
                            children: [
                              Text(
                                "Automatic date time enabled - ${DateTime.now().day}",
                              ),
                              SizedBox(height: 30),
                              ElevatedButton(
                                onPressed: () {
                                  SystemDatetimeSettings.instance
                                      .openDateTimeSettings();
                                },
                                child: Text("Open date setting"),
                              ),
                            ],
                          );
                        } else if (value.data == false) {
                          return Column(
                            children: [
                              Text("Automatic date time not enabled"),
                              SizedBox(height: 30),
                              ElevatedButton(
                                onPressed: () {
                                  SystemDatetimeSettings.instance
                                      .openDateTimeSettings();
                                },
                                child: Text("Open date setting"),
                              ),
                            ],
                          );
                        }
                        return Text("unknown");
                      },
                    ),
                    Divider(),
                    // FutureBuilder(
                    //   future: SystemDatetimeSettings.instance.getTrueTime(),
                    //   builder: (_, value) {
                    //     if (value.connectionState == ConnectionState.waiting) {
                    //       return SizedBox(
                    //         height: 40,
                    //         width: 40,
                    //         child: CircularProgressIndicator(),
                    //       );
                    //     }
                    //     if (value.data == null) {
                    //       return Text("Failed to detect NTP Server time");
                    //     }
                    //     return Column(
                    //       children: [
                    //         Text("NTP Server time - ${value.data}"),
                    //         SizedBox(height: 30),
                    //         ElevatedButton(
                    //           onPressed: () {
                    //             setState(() {});
                    //           },
                    //           child: Text("Refresh"),
                    //         ),
                    //       ],
                    //     );
                    //   },
                    // ),
                  ],
                ),
              ),
        floatingActionButton: IconButton(
          onPressed: () {
            setState(() {});
          },
          icon: Icon(Icons.refresh),
        ),
      ),
    );
  }
}
