import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _subjectCtrl = TextEditingController();
  final _messageCtrl = TextEditingController();
  bool _newsletter = false;
  String? _responseMessage;

  final List<Map<String, dynamic>> hours = [
    {"day": "Monday", "hours": "11:00 AM - 10:00 PM"},
    {"day": "Tuesday", "hours": "11:00 AM - 10:00 PM"},
    {"day": "Wednesday", "hours": "11:00 AM - 10:00 PM"},
    {"day": "Thursday", "hours": "11:00 AM - 10:00 PM"},
    {"day": "Friday", "hours": "11:00 AM - 11:00 PM"},
    {"day": "Saturday", "hours": "11:00 AM - 11:00 PM"},
    {"day": "Sunday", "hours": "12:00 PM - 9:00 PM"},
  ];

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _responseMessage =
            "Thank you, ${_nameCtrl.text}! Your message has been sent successfully. We'll get back to you within 24 hours.";
      });

      // Reset form after delay
      Future.delayed(const Duration(seconds: 5), () {
        setState(() {
          _responseMessage = null;
          _formKey.currentState!.reset();
          _nameCtrl.clear();
          _emailCtrl.clear();
          _phoneCtrl.clear();
          _subjectCtrl.clear();
          _messageCtrl.clear();
          _newsletter = false;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final today = DateFormat('EEEE').format(DateTime.now());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(44, 24, 16, 1),
        title: const Text("Contact Us"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Page Header
            Container(
              height: 200,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    "https://images.unsplash.com/photo-1552566092-0c8b3b14e1f9?ixlib=rb-4.0.3",
                  ),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Color.fromRGBO(44, 24, 16, 0.7),
                    BlendMode.darken,
                  ),
                ),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Contact Us",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "We'd love to hear from you. Get in touch today!",
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Contact Info Cards
            Wrap(
              spacing: 16,
              runSpacing: 16,
              alignment: WrapAlignment.center,
              children: [
                _contactCard(
                  Icons.location_on,
                  "Visit Us",
                  "123 Culinary Street\nFood District\nIslamabad, Pakistan 44000",
                ),
                _contactCard(
                  Icons.phone,
                  "Call Us",
                  "Main: +92 51 234 5678\nMobile: +92 300 123 4567\nReservations: +92 51 234 5679",
                ),
                _contactCard(
                  Icons.email,
                  "Email Us",
                  "General: info@dragonbites.com\nReservations: reservations@dragonbites.com\nEvents: events@dragonbites.com",
                ),
                _contactCard(
                  Icons.access_time,
                  "Business Hours",
                  "Mon-Thu: 11 AM - 10 PM\nFri-Sat: 11 AM - 11 PM\nSun: 12 PM - 9 PM",
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Contact Form
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        const Text(
                          "Send Us a Message",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: _nameCtrl,
                          decoration: const InputDecoration(
                            labelText: "Full Name",
                            border: OutlineInputBorder(),
                          ),
                          validator: (v) =>
                              v == null || v.isEmpty ? "Enter name" : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _emailCtrl,
                          decoration: const InputDecoration(
                            labelText: "Email Address",
                            border: OutlineInputBorder(),
                          ),
                          validator: (v) => v != null && v.contains("@")
                              ? null
                              : "Enter valid email",
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _phoneCtrl,
                          decoration: const InputDecoration(
                            labelText: "Phone Number",
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _subjectCtrl,
                          decoration: const InputDecoration(
                            labelText: "Subject",
                            border: OutlineInputBorder(),
                          ),
                          validator: (v) =>
                              v == null || v.isEmpty ? "Enter subject" : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _messageCtrl,
                          maxLines: 5,
                          decoration: const InputDecoration(
                            labelText: "Message",
                            border: OutlineInputBorder(),
                          ),
                          validator: (v) =>
                              v == null || v.isEmpty ? "Enter message" : null,
                        ),
                        const SizedBox(height: 16),
                        CheckboxListTile(
                          value: _newsletter,
                          onChanged: (val) =>
                              setState(() => _newsletter = val ?? false),
                          title: const Text(
                            "Subscribe to our newsletter for special offers",
                          ),
                        ),
                        const SizedBox(height: 10),
                        if (_responseMessage != null)
                          Container(
                            padding: const EdgeInsets.all(12),
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              color: Colors.green.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              _responseMessage!,
                              style: const TextStyle(color: Colors.green),
                            ),
                          ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFD4AF37),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                          ),
                          onPressed: _submitForm,
                          child: const Text(
                            "Send Message",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Hours Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Text(
                        "Operating Hours",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: 16,
                        runSpacing: 12,
                        alignment: WrapAlignment.center,
                        children: hours.map((h) {
                          final isToday = h["day"] == today;
                          return Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isToday
                                  ? const Color(0xFFD4AF37)
                                  : Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              "${h["day"]}: ${h["hours"]}",
                              style: TextStyle(
                                color: isToday ? Colors.white : Colors.black,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Map Section (static placeholder)
            Container(
              margin: const EdgeInsets.all(16),
              height: 250,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: const DecorationImage(
                  image: NetworkImage(
                    "https://maps.googleapis.com/maps/api/staticmap?center=Islamabad,Pakistan&zoom=13&size=600x300&key=YOUR_API_KEY",
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                alignment: Alignment.bottomLeft,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text(
                  "Dragon Bites • Islamabad, Pakistan",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _contactCard(IconData icon, String title, String content) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: 300,
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(icon, size: 40, color: const Color(0xFFD4AF37)),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(content, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}