import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:homeservice/features/Categories/note/data/service_firestore/firestore.dart';

class HomeScreen_note extends StatefulWidget {
  HomeScreen_note({super.key});

  @override
  State<HomeScreen_note> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen_note> {
  final user = FirebaseAuth.instance.currentUser;

  final Firestore firestore = Firestore();

  final TextEditingController textcontroler = TextEditingController();
  void opennotebox({String? docId}) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: TextField(controller: textcontroler),
        actions: [
          ElevatedButton(
            onPressed: () {
              if (docId == null) {
                firestore.addnote(textcontroler.text);
              } else {
                firestore.updatenote(docId, textcontroler.text);
              }
              textcontroler.clear();
              Navigator.pop(context);
            },
            child: Text("add"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: opennotebox,
        child: Icon(Icons.add),
      ),
      appBar: AppBar(title: Text("HomeScreen")),
      body: Center(
        child: StreamBuilder(
          stream: firestore.getnotesstream(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              List notelist = snapshot.data!.docs;
              return ListView.builder(
                itemCount: notelist.length,
                itemBuilder: (context, index) {
                  DocumentSnapshot document = notelist[index];
                  String docid = document.id;
                  Map<String, dynamic> data =
                      document.data() as Map<String, dynamic>;
                  String notetext = data["note"];
                  return ListTile(
                    title: Text(notetext),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () => opennotebox(docId: docid),
                          icon: Icon(Icons.edit),
                        ),
                        IconButton(
                          onPressed: () => firestore.delete(docid),
                          icon: Icon(Icons.delete),
                        ),
                      ],
                    ),
                  );
                },
              );
            } else {
              return Text("no data");
            }
          },
        ),
      ),
    );
  }
}
