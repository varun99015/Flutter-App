import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EventsCalendar extends StatefulWidget {
  const EventsCalendar({super.key});

  @override
  _EventsCalendarState createState() => _EventsCalendarState();
}

class _EventsCalendarState extends State<EventsCalendar> {
  final List<Map<String, dynamic>> _events = [
    {
      'date': DateTime(2023, 10, 14),
      'title': 'Annular Solar Eclipse',
      'description': 'Visible in North America',
      'reminderSet': false,
      'color': Colors.orange,
    },
    {
      'date': DateTime(2023, 11, 17, 18),
      'title': 'Leonids Meteor Shower Peak',
      'description': 'Up to 15 meteors per hour',
      'reminderSet': false,
      'color': Colors.blue,
    },
    {
      'date': DateTime(2023, 12, 13, 19),
      'title': 'Geminids Meteor Shower Peak',
      'description': 'Up to 120 meteors per hour - the best shower of the year',
      'reminderSet': false,
      'color': Colors.purple,
    },
    {
      'date': DateTime(2024, 1, 3, 20),
      'title': 'Quadrantids Meteor Shower Peak',
      'description': 'Up to 40 meteors per hour',
      'reminderSet': false,
      'color': Colors.teal,
    },
    {
      'date': DateTime(2024, 4, 8),
      'title': 'Total Solar Eclipse',
      'description': 'Visible in North America',
      'reminderSet': false,
      'color': Colors.red,
    },
  ];

  void _toggleReminder(int index) {
    setState(() {
      _events[index]['reminderSet'] = !_events[index]['reminderSet'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E21),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Astronomical Events',
          style: TextStyle(
            fontFamily: 'Orbitron',
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        itemCount: _events.length,
        itemBuilder: (context, index) {
          final event = _events[index];
          final Color eventColor = event['color'];

          return Container(
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF1D1F33),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: eventColor.withOpacity(0.2),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: eventColor.withOpacity(0.2),
                  shape: BoxShape.circle,
                  border: Border.all(color: eventColor, width: 2),
                ),
                child: Icon(
                  Icons.event,
                  color: eventColor,
                  size: 28,
                ),
              ),
              title: Text(
                event['title'],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 6),
                  Text(
                    DateFormat.yMMMd().add_jm().format(event['date']),
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    event['description'],
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
              trailing: IconButton(
                icon: Icon(
                  event['reminderSet'] ? Icons.notifications_active : Icons.notifications_none,
                  color: event['reminderSet'] ? eventColor : Colors.grey,
                  size: 28,
                ),
                onPressed: () => _toggleReminder(index),
              ),
            ),
          );
        },
      ),
    );
  }
}