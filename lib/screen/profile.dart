import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsi/models/library.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive/hive.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String? username = "";
  late Box<Library> libraryBox;
  List<Library> library = [];

  // void initState() {
  //   super.initState();
  //   libraryBox = Hive.box<Library>('library');
  //   _loadFavorites();
  // }

  _loadFavorites() {
    setState(() {
      library = libraryBox.values.toList();
    });
  }

  void _getUsername() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      username = prefs.getString("username");
    });
  }

  @override
  void initState() {
    super.initState();
    libraryBox = Hive.box<Library>('library');
    _loadFavorites();
    _getUsername();
  }

  void _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', '');
    await prefs.setString('password', '');
    await prefs.setBool('isLoggedin', false);

    Get.offNamed('login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile Page')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: Colors.grey.shade200,
              // minRadius: 20,
              // maxRadius: ,
              radius: 40,
              child: Icon(Icons.person, color: Colors.grey),
            ),
            SizedBox(height: 8),
            Text("Nama Saya Adalah ${username}"),
            SizedBox(height: 8),

            Text("Game Dimiliki : ${library.length}"),

            ElevatedButton(
              onPressed: _logout,
              child: Text("LogOut Bang"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        onTap: (int index) {
          if (index == 1) {
            Get.offNamed('/library');
          } else if (index == 2) {
            Get.offNamed('/profile');
          } else if (index == 0) {
            Get.offNamed('/home');
          }
        },
        // backgroundColor: Colors.black,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
            backgroundColor: Colors.red,
          ),
        ],
      ),
    );
  }
}
