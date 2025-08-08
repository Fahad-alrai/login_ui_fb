import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}



class _HomepageState extends State<Homepage> {
  final user=FirebaseAuth.instance.currentUser;

  Signout() async {
    await FirebaseAuth.instance.signOut();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("homepage")),
      body: Text('${user!.email}'),
      floatingActionButton: FloatingActionButton(onPressed: (() => Signout()),
      child: Icon(Icons.login_rounded),),
    );
  }
}
