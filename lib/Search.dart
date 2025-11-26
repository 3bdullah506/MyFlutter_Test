import 'package:flutter/material.dart';

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    // قائمة العناصر
    final List<ListItem> items = [
      ListItem('Item 1', 'This is a description for item 1.', Icons.home),
      ListItem('Item 2', 'This is a description for item 2.', Icons.star),
      ListItem('Item 3', 'This is a description for item 3.', Icons.settings),
      ListItem('Item 4', 'This is a description for item 4.', Icons.person),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('البحث'),
        backgroundColor: Colors.blueGrey,
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return ListTile(
            leading: Icon(item.icon, color: Colors.blueGrey[700]),
            title: Text(item.title),
            subtitle: Text(item.subtitle),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(item: item),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// تعريف class للعناصر
class ListItem {
  final String title;
  final String subtitle;
  final IconData icon;

  ListItem(this.title, this.subtitle, this.icon);
}

// صفحة التفاصيل لكل عنصر
class DetailScreen extends StatelessWidget {
  final ListItem item;

  const DetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(item.title),
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(item.icon, size: 100, color: Colors.blueGrey[700]),
            const SizedBox(height: 20),
            Text(
              item.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              item.subtitle,
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
