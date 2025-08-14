// import 'package:cloud_firestore/cloud_firestore.dart';

// class FirebaseService {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;

//   Future<void> submitContactForm(Map<String, dynamic> data) async {
//     try {
//       await _firestore.collection('contacts').add(data);
//     } catch (e) {
//       throw Exception('Error submitting form: $e');
//     }
//   }
// }