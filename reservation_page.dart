import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ReservationPage extends StatefulWidget {
  const ReservationPage({super.key});

  @override
  State<ReservationPage> createState() => _ReservationPageState();
}

class _ReservationPageState extends State<ReservationPage> {
  final _formKey = GlobalKey<FormState>();

  String? _name, _email, _phone, _specialRequest;
  DateTime? _date;
  TimeOfDay? _time;
  int _guests = 2;

  final _dateController = TextEditingController();
  final _timeController = TextEditingController();

  @override
  void dispose() {
    _dateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 1),
    );
    if (picked != null) {
      setState(() {
        _date = picked;
        _dateController.text = DateFormat("dd MMM yyyy").format(picked);
      });
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _time = picked;
        _timeController.text = picked.format(context);
      });
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Reservation submitted successfully!"),
          backgroundColor: Color(0xFFD4AF37),
        ),
      );

      // TODO: send data to backend
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Table Reservation"),
        backgroundColor: const Color.fromRGBO(44, 24, 16, 1),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 200,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/table_reservation.jpg"),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black45,
                    BlendMode.darken,
                  ),
                ),
              ),
              alignment: Alignment.center,
              child: const Text(
                "Reserve Your Table",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      blurRadius: 6,
                      color: Colors.black,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  // Name
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: "Full Name",
                      border: OutlineInputBorder(),
                    ),
                    validator: (val) =>
                        val == null || val.isEmpty ? "Enter your name" : null,
                    onSaved: (val) => _name = val,
                  ),
                  const SizedBox(height: 16),

                  // Email
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: "Email",
                      border: OutlineInputBorder(),
                    ),
                    validator: (val) => val != null && val.contains("@")
                        ? null
                        : "Enter a valid email",
                    onSaved: (val) => _email = val,
                  ),
                  const SizedBox(height: 16),

                  // Phone
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: "Phone Number",
                      border: OutlineInputBorder(),
                    ),
                    validator: (val) => val != null && val.length >= 10
                        ? null
                        : "Enter valid phone",
                    onSaved: (val) => _phone = val,
                  ),
                  const SizedBox(height: 16),

                  // Date picker
                  TextFormField(
                    controller: _dateController,
                    readOnly: true,
                    decoration: const InputDecoration(
                      labelText: "Date",
                      border: OutlineInputBorder(),
                      suffixIcon: Icon(Icons.calendar_today),
                    ),
                    onTap: _pickDate,
                    validator: (_) => _date == null ? "Pick a date" : null,
                  ),
                  const SizedBox(height: 16),

                  // Time picker
                  TextFormField(
                    controller: _timeController,
                    readOnly: true,
                    decoration: const InputDecoration(
                      labelText: "Time",
                      border: OutlineInputBorder(),
                      suffixIcon: Icon(Icons.access_time),
                    ),
                    onTap: _pickTime,
                    validator: (_) => _time == null ? "Pick a time" : null,
                  ),
                  const SizedBox(height: 16),

                  // Guests
                  DropdownButtonFormField<int>(
                    value: _guests,
                    decoration: const InputDecoration(
                      labelText: "Guests",
                      border: OutlineInputBorder(),
                    ),
                    items: List.generate(
                      10,
                      (i) => DropdownMenuItem(
                        value: i + 1,
                        child: Text("${i + 1}"),
                      ),
                    ),
                    onChanged: (val) => setState(() => _guests = val!),
                  ),
                  const SizedBox(height: 16),

                  // Special requests
                  TextFormField(
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: "Special Requests",
                      border: OutlineInputBorder(),
                    ),
                    onSaved: (val) => _specialRequest = val,
                  ),
                  const SizedBox(height: 24),

                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD4AF37),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: _submit,
                    icon: const Icon(Icons.check_circle, color: Colors.white),
                    label: const Text(
                      "Confirm Reservation",
                      style: TextStyle(color: Colors.white, fontSize: 16),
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
