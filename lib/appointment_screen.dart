import 'package:flutter/material.dart';

class AppointmentScreen extends StatelessWidget {
  const AppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Appointments'),
        centerTitle: true,
        backgroundColor: Colors.pinkAccent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 20),
          const Text(
            'Your Appointments',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          _buildAppointmentCard('Haircut', 'Monday, 9:00 AM'),
          _buildAppointmentCard('Facial', 'Wednesday, 11:00 AM'),
          _buildAppointmentCard('Manicure', 'Friday, 2:00 PM'),
        ],
      ),
    );
  }

  Widget _buildAppointmentCard(String service, String dateTime) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: ListTile(
        leading: const Icon(Icons.event_available, color: Colors.pinkAccent),
        title: Text(service, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(dateTime),
        trailing: const Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}
