// Hapus import yang duplikat dan salah
// import 'game_store.dart' hide GameStore;

// Gunakan import yang benar dan konsisten
import 'package:coba1/LoginPage.dart';
import 'package:coba1/screen/detail_page.dart';
import 'package:coba1/screen/game_store.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final String username;
  HomePage({super.key, required this.username});

  // Daftar data game dummy dengan URL GAMBAR BARU
  final List<GameStore> gameList = [
    GameStore(
      name: 'Beat Saber',
      releaseDate: '22 May, 2019',
      tags: ['VR', 'Rhythm', 'Music', 'Indie'],
      price: 'Rp 139.999',
      about:
          'Beat Saber is an immersive rhythm experience you have never seen before! Enjoy tons of handcrafted levels and swing your way through the pulsing music beats, surrounded by a futuristic world. Use your sabers to slash the beats as they come flying at you – every beat indicates which saber you need to use and the direction you need to match. With Beat Saber you become a dancing superhero!',
      imageUrls: [
        'https://cdn.akamai.steamstatic.com/steam/apps/620980/header.jpg',
        'https://cdn.akamai.steamstatic.com/steam/apps/620980/ss_1881ae4f153faf0d1ccecca60fbdac5b43ad57eb.jpg',
        'https://cdn.akamai.steamstatic.com/steam/apps/620980/ss_114dc9a9f27666b2d56801ba49a1db8fa202b6ee.jpg',
      ],
      reviewAverage: '96%',
      reviewCount: '59283',
      linkStore: 'https://store.steampowered.com/app/620980/Beat_Saber/',
    ),
    GameStore(
      name: 'Stray',
      releaseDate: '19 Jul, 2022',
      tags: ['Cats', 'Adventure', 'Cyberpunk', 'Atmospheric'],
      price: 'Rp 149.999',
      about:
          'Stray is a third-person cat adventure game set amidst the detailed, neon-lit alleys of a decaying cybercity and the murky environments of its seedy underbelly. Roam surroundings high and low, defend against unforeseen threats and solve the mysteries of this unwelcoming place inhabited by curious droids and dangerous creatures.',
      imageUrls: [
        'https://cdn.akamai.steamstatic.com/steam/apps/1332010/header.jpg',
        'https://cdn.akamai.steamstatic.com/steam/apps/1332010/ss_88e209a90c2039fa76bca6fa08c641365be38d50.jpg',
        'https://cdn.akamai.steamstatic.com/steam/apps/1332010/ss_2221af260c64362fdc835a9dca65f6f1d1192b25.jpg',
      ],
      reviewAverage: '97%',
      reviewCount: '73312',
      linkStore: 'https://store.steampowered.com/app/1332010/Stray/',
    ),
    GameStore(
      name: 'Phasmophobia',
      releaseDate: '19 Sep, 2020',
      tags: ['Horror', 'Online Co-Op', 'VR', 'Multiplayer'],
      price: 'Rp 89.999',
      about:
          'Phasmophobia is a 4 player online co-op psychological horror where you and your team members of paranormal investigators will enter haunted locations filled with paranormal activity and gather as much evidence of the paranormal as you can. You will use your ghost hunting equipment to search for and record evidence of whatever ghost is haunting the location to sell onto a ghost removal team.',
      imageUrls: [
        'https://cdn.akamai.steamstatic.com/steam/apps/739630/header.jpg',
        'https://cdn.akamai.steamstatic.com/steam/apps/739630/ss_91bca60a51dce60d680a8fb4efcdecf740b3a3d1.jpg',
        'https://cdn.akamai.steamstatic.com/steam/apps/739630/ss_13dde9450dd7c7f70b31ccbaa16ac1f5d3822289.jpg',
      ],
      reviewAverage: '97%',
      reviewCount: '388234',
      linkStore: 'https://store.steampowered.com/app/739630/Phasmophobia/',
    ),
    GameStore(
      name: 'Dota 2',
      releaseDate: '10 Jul, 2013',
      tags: ['Free to Play', 'MOBA', 'Strategy', 'Multiplayer'],
      price: 'Free to PLay',
      about:
          'The most-played game on Steam.Every day, millions of players worldwide enter battle as one of over a hundred Dota heroes. And no matter if it is their 10th hour of play or 1,000th, there is always something new to discover. With regular updates that ensure a constant evolution of gameplay, features, and heroes, Dota 2 has truly taken on a life of its own.',
      imageUrls: [
        'https://cdn.akamai.steamstatic.com/steam/apps/570/header.jpg',
        'https://cdn.akamai.steamstatic.com/steam/apps/570/ss_7ab506679d42bfc0c0e40639887176494e0466d9.jpg',
        'https://cdn.akamai.steamstatic.com/steam/apps/570/ss_1f3b5f5ccf8b159294914c3fe028128a787304b6.jpg',
      ],
      reviewAverage: '82%',
      reviewCount: '1820420',
      linkStore: 'https://store.steampowered.com/app/570/Dota_2/',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Game Store"),
        backgroundColor: Color(0xFF1a202c),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Profil $username')));
            },
            icon: Icon(Icons.person),
          ),
          IconButton(
            onPressed: () {
              _logout(context);
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      backgroundColor: Color(0xFF2d3748),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              "Popular Games",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(10.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10.0,
                mainAxisSpacing: 10.0,
                childAspectRatio: 0.75,
              ),
              itemCount: gameList.length,
              itemBuilder: (context, index) {
                final game = gameList[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailPage(game: game),
                      ),
                    );
                  },
                  child: Card(
                    color: Color(0xFF4a5568),
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Hero(
                            tag: game.name,
                            child: Image.network(
                              game.imageUrls[0],
                              fit: BoxFit.cover,
                              width: double.infinity,
                              // TAMBAHAN: Menampilkan icon jika gambar gagal dimuat
                              errorBuilder: (context, error, stackTrace) {
                                return Center(
                                  child: Icon(
                                    Icons.image_not_supported,
                                    color: Colors.grey,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                game.name,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 5),
                              Text(
                                game.price,
                                style: TextStyle(
                                  color: Colors.greenAccent,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _logout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) {
          return LoginPage();
        },
      ),
      (route) => false,
    );
  }
}
