
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_for_class/pages/shared_pref_page.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        primarySwatch: Colors.blue,
      ),
      home: SharedPrefPage()
    ),
  );
}
