import 'package:flutter/material.dart';

class QuotePage extends StatefulWidget {
  const QuotePage({super.key});

  @override
  State<QuotePage> createState() => _QuotePageState();
}

class _QuotePageState extends State<QuotePage> {
  List<String> quotes = [
    '"Education is the most powerful weapon which you can use to change the world."\n- Nelson Mandela',
    '"Success is not final, failure is not fatal: It is the courage to continue that counts."\n- Winston Churchill',
    '"Success is the sum of small efforts repeated day-in and day-out."\n- Robert Collier',
  ];

  void _editQuote(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Quote can\'t be edited!'),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.blueAccent,
      ),
    );
  }

  void _deleteQuote(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Quote can\'t be deleted!'),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.redAccent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text ('Inspirational Quotes For Students'),
        backgroundColor: const Color.fromARGB(255, 92, 89, 97),
        centerTitle: true,
        titleTextStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color.fromARGB(255, 0, 0, 0),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.builder(
          itemCount: quotes.length,
          itemBuilder: (context, index) {
            return Card(
              color: Colors.deepPurple.shade50,
              elevation: 4,
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      quotes[index],
                      style: const TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                        color: Colors.black87,
                        height: 1.3,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () => _editQuote(index),
                          icon: const Icon(Icons.edit, color: Colors.blue, size: 22),
                          tooltip: 'Edit Quote',
                        ),
                        const SizedBox(width: 10),
                        IconButton(
                          onPressed: () => _deleteQuote(index),
                          icon: const Icon(Icons.delete, color: Colors.red, size: 22),
                          tooltip: 'Delete Quote',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
