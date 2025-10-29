import 'package:flutter/material.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const pink = Color(0xFFFF69B4);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Terms & Conditions', style: TextStyle(color: pink)),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Terms and Conditions',
              style: TextStyle(
                  color: pink, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'Welcome to Aloha R.M.R Bloom & Blend. By using our services, booking appointments, or interacting with our application, you agree to comply with and be bound by the following terms and conditions.',
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              '1. Appointments and Bookings',
              style: TextStyle(
                  color: pink, fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              'Appointments are confirmed only after booking in the app. We reserve the right to reschedule or cancel appointments.',
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              '2. Payments and Fees',
              style: TextStyle(
                  color: pink, fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              'Payments must be completed via approved methods. Fees are non-refundable unless stated otherwise.',
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              '3. Cancellations and No-Shows',
              style: TextStyle(
                  color: pink, fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              'Clients may cancel or reschedule within the app. No-shows may result in restrictions.',
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              '4. Use of the App',
              style: TextStyle(
                  color: pink, fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              'Clients must use the app responsibly. Sharing login credentials is prohibited.',
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              '5. Personal Information',
              style: TextStyle(
                  color: pink, fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              'We collect necessary personal data to provide services and protect privacy according to laws.',
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
