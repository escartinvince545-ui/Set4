import 'package:flutter/material.dart';

void main() {
  runApp(FitnessApp());
}

class FitnessApp extends StatelessWidget {
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fitness Class Schedule',
      home: FitnessSchedulePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class FitnessSchedulePage extends StatelessWidget{

  final List<Map<String, String>> classes = [
  {'class': 'Yoga', 'schedule': 'Monday – 8:00 AM'},
  {'class': 'Zumba', 'schedule': 'Wednesday – 6:00 PM'},
  {'class': 'Pilates', 'schedule': 'Friday – 7:00 AM'},
  {'class': 'Spin Class', 'schedule': 'Saturday – 9:00 AM'},
];

@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Weekly Fitness Classes'),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: classes.length,
        itemBuilder: (context, index) {
          final fitnessClass = classes[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            child: ListTile(
              leading: Icon(Icons.fitness_center, color: Colors.blueAccent),
              title: Text(fitnessClass['class']!),
              subtitle: Text(fitnessClass['schedule']!),
              trailing: ElevatedButton(
                child: Text('Book'),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('You booked ${fitnessClass['class']} class!'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
              ),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'You selected ${fitnessClass['class']} – ${fitnessClass['schedule']}',
                    ),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}



