import 'package:flutter/material.dart';
import 'package:sewa_lapangan/packageduration_page.dart';

class FavoritePage extends StatelessWidget {
  final List<Map<String, dynamic>> favoriteCourts;

  const FavoritePage({super.key, required this.favoriteCourts});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Favorite Courts",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.redAccent,
      ),
      body: favoriteCourts.isEmpty
          ? const Center(
              child: Text(
                "No favorites yet 💔",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: favoriteCourts.length,
              itemBuilder: (context, index) {
                final court = favoriteCourts[index];
                return Card(
                  elevation: 4,
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        court["image"],
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      court["name"],
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    subtitle: Text(court["price"]),
                    trailing: IconButton(
                      icon: const Icon(Icons.arrow_forward_ios),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PackagedurationPage(),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
