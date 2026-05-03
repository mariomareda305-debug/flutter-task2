import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'welcome_screen.dart';

void main() {
  runApp(DevicePreview(enabled: true, builder: (context) => const MyApp()));
}

class MyApp extends StatelessWidget {
  // تم حل مشكلة use_super_parameters
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // تم حذف useInheritedMediaQuery لأنها أصبحت deprecated
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,

      title: 'Flutter Filters App',
      theme: ThemeData.dark(),
      home: const WelcomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
