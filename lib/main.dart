import 'dart:core';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  //it is neccessary to do before initalizing the shared preferences
  WidgetsFlutterBinding.ensureInitialized();

  //initalizing pref
  await UserSimplePrefrences.init();
  runApp(const MyApp());
}

//MyApp
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Home());
  }
}

//Shared Prefrencess class
class UserSimplePrefrences {
  static SharedPreferences? _preferences;

  //function to initalize the Shared Preferences
  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  //function to save the data
  static Future<void> saveString({
    required String key,
    required String value,
  }) async {
    _preferences?.setString(key, value);
  }

  //function to get the saved data
  static Future<String?> getString({required String key}) async {
    return _preferences?.getString(key);
  }
}

//Home
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  TextEditingController nameController = TextEditingController();
  TextEditingController ageController = TextEditingController();

  //initializing controller value with the last saved value via method setSavedValue
  @override
  void initState() {
    setSavedValue();
    super.initState();
  }

  //setSavedValue
  void setSavedValue() async {
    nameController.text =
        await UserSimplePrefrences.getString(key: 'name') ?? '';
    ageController.text = await UserSimplePrefrences.getString(key: 'age') ?? '';
  }

  @override
  Widget build(_) {
    return Scaffold(
      appBar: AppBar(title: Text('Shared Preferences'), centerTitle: true),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          customTextField(controller: nameController, hintText: 'name'),
          SizedBox(height: 10),
          customTextField(controller: ageController, hintText: 'age'),
          SizedBox(height: 10),
          customElevatedButton(
            voidCallback: () async {
              UserSimplePrefrences.saveString(
                key: 'name',
                value: nameController.text,
              );
              UserSimplePrefrences.saveString(
                key: 'age',
                value: ageController.text,
              );
            },
            text: 'save',
          ),
        ],
      ),
    );
  }
}

//custom Text field Widget
Widget customTextField({
  required TextEditingController controller,
  String? hintText,
}) {
  return TextField(
    controller: controller,
    decoration: InputDecoration(
      border: OutlineInputBorder(),
      hintText: hintText,
    ),
  );
}

//custom Elevated Button
Widget customElevatedButton({
  required VoidCallback voidCallback,
  required String text,
}) {
  return ElevatedButton(onPressed: voidCallback, child: Text(text));
}
