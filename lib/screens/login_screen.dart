import 'package:flash_chat_ultra/screens/chat_screen.dart';
import 'package:flutter/material.dart';
import 'package:flash_chat_ultra/constants.dart';
import '../components/reusable_padded_material_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginScreen extends StatefulWidget {
  static const String route = 'login';

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late String email;
  late String password;
  late FirebaseAuth _auth;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _auth = FirebaseAuth.instance;
  }

  void trgModal(bool isOn) {
    setState(() {
      _saving = isOn;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: _saving,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.lightBlueAccent,
          title: const Text('Login'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Padding(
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
                    hintText: 'Enter your password.'),
              ),
              const SizedBox(
                height: 24.0,
              ),
              ReusablePaddedMaterialButton(
                buttonColor: Colors.lightBlueAccent,
                buttonText: 'Log In',
                onPress: () async{
                  try{
                    trgModal(true);
                    final UserCredential userCredential = await _auth.signInWithEmailAndPassword(email: email, password: password);
                    if (userCredential.user != null) {
                      Navigator.pushNamed(context, ChatScreen.route);
                    }
                    trgModal(false);
                  }
                  catch(e){
                    print(e);
                    trgModal(false);
                    
                    // Check if authentication actually succeeded despite the error
                    if (_auth.currentUser != null) {
                      // Authentication worked, ignore the type cast error and navigate
                      Navigator.pushNamed(context, ChatScreen.route);
                    } else {
                      // Real authentication error, show to user
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Login failed: ${e.toString()}')),
                      );
                    }
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
