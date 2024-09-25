import 'package:flash_chat_ultra/screens/login_screen.dart';
import 'package:flash_chat_ultra/screens/registration_screen.dart';
import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flash_chat_ultra/components/reusable_padded_material_button.dart';

class WelcomeScreen extends StatefulWidget {
  static const String route = 'welcome';

  @override
  _WelcomeScreenState createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation animation;

  @override
  void initState() {
    super.initState();

    // 3 key of animation - controller, ticker, animation value //

    controller = AnimationController(
        duration: const Duration(milliseconds: 1000), vsync: this);
    animation = ColorTween(begin: Colors.blueGrey, end: Colors.white)
        .animate(controller);
    controller.forward();
    // animation.addStatusListener((status) {
    //   if(animation.status == AnimationStatus.completed){
    //     controller.reverse(from: 1.0);
    //   }
    //   else if(animation.status == AnimationStatus.dismissed){
    //     controller.forward();
    //   };
    // });

    // rem i searched its a tracker each time the controller trigger over and over again its necessery
    controller.addListener(
      () {
        // each tick trigger the set state with every tick to make the color change and show u multiple transition color
        setState(() {});
      },
    );
  }

  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: animation.value,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              children: <Widget>[
                Hero(
                  tag: 'logo',
                  child: SizedBox(
                    height: 60,
                    child: Image.asset('images/logo.png'),
                  ),
                ),
                AnimatedTextKit(repeatForever: false, animatedTexts: [
                  TypewriterAnimatedText('Flash Chat',
                      textStyle: const TextStyle(
                        fontSize: 45.0,
                        color: Colors.black,
                        fontWeight: FontWeight.w900,
                      ),
                      speed: const Duration(milliseconds: 200)),
                ]),
              ],
            ),
            const SizedBox(
              height: 48.0,
            ),
            ReusablePaddedMaterialButton(
              buttonColor: Colors.lightBlueAccent,
              buttonText: 'Log In',
              onPress: () {
                Navigator.pushNamed(context, LoginScreen.route);
              },
            ),
            ReusablePaddedMaterialButton(
              buttonColor: Colors.blueAccent,
              buttonText: 'Register',
              onPress: () {
                Navigator.pushNamed(context, RegistrationScreen.route);
              },
            )
          ],
        ),
      ),
    );
  }
}
