import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

class Firestore {
  final CollectionReference notes = FirebaseFirestore.instance.collection(
    "notes",
  );
  // addnote
  Future<void> addnote(String note) {
    return notes.add({"note": note, "timestamp": Timestamp.now()});
  }

  // readnotes
  Stream<QuerySnapshot> getnotesstream() {
    final noteStream = notes.orderBy("timestamp", descending: true).snapshots();
    return noteStream;
  }

  // update
  Future<void> updatenote(String docId, String newnote) {
    return notes.doc(docId).update({
      "note": newnote,
      "timestamp": Timestamp.now(),
    });
  }

  // delete
  Future<void> delete(String docId) {
    return notes.doc(docId).delete();
  }
}
