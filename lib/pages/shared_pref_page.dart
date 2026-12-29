import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_for_class/shared_pref/shared_pref.dart';
import '../model/user.dart';

class SharedPrefPage extends StatefulWidget {
  const SharedPrefPage({super.key});

  @override
  State<SharedPrefPage> createState() => _SharedPrefPageState();
}

class _SharedPrefPageState extends State<SharedPrefPage> {
  final _gap = const SizedBox(height: 8);
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  User? user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shared Preference')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextFormField(
              controller: _usernameController,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            _gap,
            TextFormField(
              obscureText: true,
              controller: _passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
            ),
            _gap,
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  SharedPref sharedPref = SharedPref();

                  var user = User(
                    username: _usernameController.text.trim(),
                    password: _passwordController.text.trim(),
                  );

                  sharedPref.addUser(user);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('user added'),
                    ),
                  );
                },
                child: const Text('Add'),
              ),
            ),
            _gap,
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  SharedPref sharedPref = SharedPref();
                  user = await sharedPref.getUser();

                  setState(() {});
                },
                child: const Text('Get data'),
              ),
            ),
            if (user != null)
              Text(
                'username: ${user!.username}, password: ${user!.password}',
              ),
          ],
        ),
      ),
    );
  }
}