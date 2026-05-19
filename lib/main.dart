import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:get/get.dart';
import 'package:responsi/models/library.dart';
import 'package:responsi/routes/routes.dart';
import 'package:responsi/screen/detail_page.dart';
import 'package:responsi/screen/home_page.dart';
import 'package:responsi/screen/library_page.dart';
import 'package:responsi/screen/login_page.dart';
import 'package:responsi/screen/profile.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(LibraryAdapter());
  await Hive.openBox<Library>('library');

  runApp(
    GetMaterialApp(
      home: HomePage(),
      initialRoute: "/login",
      getPages: [
        GetPage(name: Routes.login, page: () => LoginPage()),
        // // GetPage(name: Routes.register, page: () => RegisterPage()),
        GetPage(name: Routes.home, page: () => HomePage()),
        GetPage(name: Routes.detail, page: () => DetailPage()),
        GetPage(name: Routes.library, page: () => LibraryPage()),
        GetPage(name: Routes.profile, page: () => ProfilePage()),
      ],
    ),
  );
}
