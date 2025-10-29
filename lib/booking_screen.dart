import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  String fullName = "";
  String contact = "";
  String selectedService = "";
  DateTime? selectedDate;

  final List<String> services = [
    "Haircut",
    "Facial",
    "Manicure",
    "Pedicure",
    "Massage"
  ];

  @override
  void initState() {
    super.initState();
    _fetchUserInfo();
  }

  Future<void> _fetchUserInfo() async {
    final user = _auth.currentUser;
    if (user != null) {
      final doc = await _firestore.collection('users').doc(user.uid).get();
      if (doc.exists) {
        setState(() {
          fullName = doc.data()?['fullName'] ?? "";
          contact = doc.data()?['contact'] ?? "";
        });
      }
    }
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  Future<void> _bookAppointment() async {
    if (selectedService.isEmpty || selectedDate == null) {
      _showSnack("Please select service and date");
      return;
    }

    try {
      await _firestore.collection('appointments').add({
        'fullName': fullName,
        'contact': contact,
        'service': selectedService,
        'date': selectedDate,
        'userId': _auth.currentUser?.uid,
        'timestamp': FieldValue.serverTimestamp(),
      });

      _showSnack("Appointment booked successfully");
      setState(() {
        selectedService = "";
        selectedDate = null;
      });
    } catch (e) {
      _showSnack("Failed to book appointment: $e");
    }
  }

  void _showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.pinkAccent),
    );
  }

  @override
  Widget build(BuildContext context) {
    const pink = Color(0xFFFF69B4);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Book Appointment", style: TextStyle(color: pink)),
        backgroundColor: Colors.black,
      ),
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Full Name", style: const TextStyle(color: Colors.white70)),
            TextField(
              readOnly: true,
              controller: TextEditingController(text: fullName),
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[900],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text("Contact Number", style: const TextStyle(color: Colors.white70)),
            TextField(
              readOnly: true,
              controller: TextEditingController(text: contact),
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[900],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text("Select Service", style: const TextStyle(color: Colors.white70)),
            DropdownButtonFormField<String>(
              initialValue: selectedService.isEmpty ? null : selectedService,
              items: services
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (val) => setState(() => selectedService = val ?? ""),
              dropdownColor: Colors.grey[900],
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[900],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text(
                  selectedDate == null
                      ? "Select Date"
                      : "${selectedDate!.month}/${selectedDate!.day}/${selectedDate!.year}",
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: _selectDate,
                  style: ElevatedButton.styleFrom(backgroundColor: pink),
                  child: const Text("Pick Date"),
                ),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _bookAppointment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: pink,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text("Book Appointment",
                    style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
