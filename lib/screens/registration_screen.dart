import 'package:flash_chat_ultra/components/reusable_padded_material_button.dart';
import 'package:flash_chat_ultra/screens/chat_screen.dart';
import 'package:flutter/material.dart';
import 'package:flash_chat_ultra/constants.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class RegistrationScreen extends StatefulWidget {
  static const String route = 'registration';

  @override
  _RegistrationScreenState createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  late String email;
  late String password;
  late FirebaseAuth _auth;
  bool _saving = false;

  // edit: its a nice approch //

  void trgModal(bool isOn) {
    setState(() {
      _saving = isOn;
    });
  }

  @override
  void initState() {
    super.initState();
    _auth = FirebaseAuth.instance;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text('Register'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ModalProgressHUD(
        inAsyncCall: _saving,
        // this tell which is gonna give values to inAsyncCall i guess les test it out  //
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Hero(
                tag: 'logo',
                child: SizedBox(
                  height: 200.0,
                  child: Image.asset('images/logo.png'),
                ),
              ),
              const SizedBox(
                height: 48.0,
              ),
              TextField(
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.emailAddress,
                  onChanged: (value) {
                    email = value;
                  },
                  decoration: kTextFieldDecorantion.copyWith(
                      hintText: 'Enter your email')),
              const SizedBox(
                height: 8.0,
              ),
              TextField(
                  textAlign: TextAlign.center,
                  obscureText: true,
                  onChanged: (value) {
                    password = value;
                  },
                  decoration: kTextFieldDecorantion.copyWith(
                      hintText: 'Enter your password')),
              const SizedBox(
                height: 24.0,
              ),
              ReusablePaddedMaterialButton(
                  buttonColor: Colors.blueAccent,
                  buttonText: 'Register',
                  onPress: () async {
                    try {
                      trgModal(true);
                      final UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
                          email: email, password: password);
                      // after that new user is created in our firebase data if u check on website //
                      if (userCredential.user != null) {
                        Navigator.pushNamed(context, ChatScreen.route);
                      }
                      trgModal(false);
                    } catch (e) {
                      print(e);
                      trgModal(false);
                      
                      // Check if registration actually succeeded despite the error
                      if (_auth.currentUser != null) {
                        // Registration worked, ignore the type cast error and navigate
                        Navigator.pushNamed(context, ChatScreen.route);
                      } else {
                        // Real registration error, show to user
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Registration failed: ${e.toString()}')),
                        );
                      }
                    }
                  })
            ],
          ),
        ),
      ),
    );
  }
}
