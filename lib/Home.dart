import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomePageState();
}

class _HomePageState extends State<Home> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _copiedController = TextEditingController();

  // نسخ النص من الحقل الأول إلى الحقل الثاني
  void _copyName() {
    setState(() {
      _copiedController.text = _nameController.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الصفحة الرئيسية'),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'أدخل نص هنا',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _copiedController,
              decoration: InputDecoration(
                labelText: 'النص المنسوخ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                ),
              ),
              readOnly: true,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _copyName,
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12)),
              child: const Text('نسخ النص'),
            ),
          ],
        ),
      ),
    );
  }
}
