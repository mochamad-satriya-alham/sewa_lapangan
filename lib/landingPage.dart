import 'package:flutter/material.dart';
import 'package:sewa_lapangan/packageduration_page.dart';
import 'package:sewa_lapangan/favorite_page.dart';

class Landingpage extends StatefulWidget {
  const Landingpage({super.key});

  @override
  State<Landingpage> createState() => _LandingpageState();
}

class _LandingpageState extends State<Landingpage> {
  // Daftar data lapangan
  final List<Map<String, dynamic>> courts = [
    {
      "name": "Futsal Court A",
      "image": "images/putsal.jpg",
      "price": "Rp 50,000/hour",
      "rating": "4.8",
      "description": "Indoor • Air Conditioned",
    },
    {
      "name": "Basketball Court B",
      "image": "images/basket.jpg",
      "price": "Rp 75,000/hour",
      "rating": "4.7",
      "description": "Outdoor • Premium Floor",
    },
    {
      "name": "Badminton Court C",
      "image": "images/badminton.jpg",
      "price": "Rp 45,000/hour",
      "rating": "4.9",
      "description": "Indoor • Wooden Floor",
    },
    {
      "name": "Tennis Court D",
      "image": "images/tennis.jpg",
      "price": "Rp 80,000/hour",
      "rating": "4.6",
      "description": "Outdoor • Hard Surface",
    },
    {
      "name": "Volleyball Court E",
      "image": "images/volly.jpg",
      "price": "Rp 60,000/hour",
      "rating": "4.5",
      "description": "Indoor • Synthetic Floor",
    },
  ];

  // Daftar favorite
  List<Map<String, dynamic>> favoriteCourts = [];

  void toggleFavorite(Map<String, dynamic> court) {
    setState(() {
      if (favoriteCourts.contains(court)) {
        favoriteCourts.remove(court);
      } else {
        favoriteCourts.add(court);
      }
    });
  }

  bool isFavorite(Map<String, dynamic> court) {
    return favoriteCourts.contains(court);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Sports Courts",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blueGrey,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      FavoritePage(favoriteCourts: favoriteCourts),
                ),
              );
            },
          ),
        ],
      ),
      backgroundColor: Colors.grey[200],
      body: SingleChildScrollView(
        child: Column(
          children: courts.map((court) {
            bool fav = isFavorite(court);
            return Card(
              elevation: 5,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 160,
                    width: double.infinity,
                    child: Image.asset(
                      court["image"],
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                court["name"],
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 20,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  court["rating"],
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                GestureDetector(
                                  onTap: () => toggleFavorite(court),
                                  child: Icon(
                                    fav
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: fav ? Colors.red : Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          court["description"],
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              court["price"],
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const PackagedurationPage(),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 24, vertical: 12),
                              ),
                              child: const Text(
                                "Select",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
