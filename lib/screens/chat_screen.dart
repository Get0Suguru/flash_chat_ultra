import 'package:flutter/material.dart';
import 'package:flash_chat_ultra/constants.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatScreen extends StatefulWidget {
  static const String route = 'chat';

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late FirebaseAuth _auth; // instance of authentication
  late FirebaseFirestore _cloud; // instance of cloud
  late User? loggedinUser;
  late String theMessage;

  // now our user is made we need his email id but why we push data from one screen to other when we have firebase access to data
  // so here we create the method to get the user's email who is signed in

  void getCurrentUserDetails() async {
    try {
      loggedinUser = _auth.currentUser;
      print(loggedinUser?.email);
    } catch (e) {
      print(e);
    }
  }

  void messageStream() async {
    await for (var snapshot in _cloud.collection('messages').snapshots()) {
      for (var message in snapshot.docs) {
        print(message.data());
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _auth = FirebaseAuth.instance;
    _cloud = FirebaseFirestore.instance;
    getCurrentUserDetails();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: null,
        actions: <Widget>[
          IconButton(
              icon: const Icon(Icons.close),
              onPressed: () {
                messageStream();
                // _auth.signOut();
                // Navigator.pop(context);
              }),
        ],
        title: const Text('⚡️Chat'),
        backgroundColor: Colors.lightBlueAccent,
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            StreamBuilder<QuerySnapshot>(
                stream: _cloud.collection('messages').snapshots(),
                builder: (context, snapshot) {
                  if(snapshot.hasData){
                    final messages = snapshot.data!.docs;
                    List<Text> messagesWidgets = [];
                    for(var message in messages) {
                      final messageData = message.data() as Map<String, dynamic>;
                      final messageText = messageData['text'] ?? '';
                      final messageSender = messageData['sender'] ?? '';

                      final messageWidget = Text('$messageText from $messageSender');
                      messagesWidgets.add(messageWidget);
                    }
                    return Expanded(
                      child: ListView(
                        children: messagesWidgets,
                      ),
                    );
                  }
                  return const Center(child: CircularProgressIndicator());
                }
            ),
            Container(
              decoration: kMessageContainerDecoration,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Expanded(
                    child: TextField(
                      onChanged: (value) {
                        //Do something with the user input.
                        theMessage = value;
                      },
                      decoration: kMessageTextFieldDecoration,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // theMessage + logged in user (we got the data its time to send)
                      _cloud.collection('messages').add(
                          {'sender': loggedinUser?.email, 'text': theMessage});
                    },
                    child: const Text(
                      'Send',
                      style: kSendButtonTextStyle,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
