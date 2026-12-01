import 'package:flutter/material.dart';

void main() {
  runApp(const MarvelFlix());
}

class MarvelFlix extends StatelessWidget {
  const MarvelFlix({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MARVELFLIX',
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Color merah = const Color(0xFFE62429);
  final TextEditingController search = TextEditingController();
  final FocusNode searchFocus = FocusNode();

  String keyword = '';
  String kategori = 'All';
  int halamanAktif = 0;

  final Set<String> favorit = {};

  final List<Map<String, String>> films = [
    {
      'judul': 'Iron Man',
      'tahun': '2008',
      'kategori': 'Iron Man',
      'rating': '9.5',
      'poster':
          'https://image.tmdb.org/t/p/w500/78lPtwv72eTNqFW9COBYI0dWDJa.jpg',
      'deskripsi':
          'Tony Stark menciptakan baju zirah canggih dan menjadi Iron Man.'
    },
    {
      'judul': 'The Avengers',
      'tahun': '2012',
      'kategori': 'Avengers',
      'rating': '8.0',
      'poster':
          'https://image.tmdb.org/t/p/w500/RYMX2wcKCBAr24UyPD7xwmjaTn.jpg',
      'deskripsi':
          'Para superhero berkumpul untuk melindungi bumi.'
    },
    {
      'judul': 'Infinity War',
      'tahun': '2018',
      'kategori': 'Avengers',
      'rating': '8.4',
      'poster':
          'https://image.tmdb.org/t/p/w500/7WsyChQLEftFiDOVTGkv3hFpyyt.jpg',
      'deskripsi':
          'Para Avengers menghadapi Thanos.'
    },
    {
      'judul': 'Endgame',
      'tahun': '2019',
      'kategori': 'Avengers',
      'rating': '8.4',
      'poster':
          'https://image.tmdb.org/t/p/w500/or06FN3Dka5tukK1e9sl16pB3iy.jpg',
      'deskripsi':
          'Para pahlawan berusaha memulihkan alam semesta.'
    },
    {
      'judul': 'Spider-Man: No Way Home',
      'tahun': '2021',
      'kategori': 'Spider-Man',
      'rating': '8.2',
      'poster':
          'https://image.tmdb.org/t/p/w500/1g0dhYtq4irTY1GPXvft6k4YLjm.jpg',
      'deskripsi':
          'Peter Parker menghadapi masalah setelah identitasnya terbongkar.'
    },
    {
      'judul': 'Doctor Strange',
      'tahun': '2016',
      'kategori': 'Other',
      'rating': '8.5',
      'poster':
          'https://image.tmdb.org/t/p/w500/uGBVj3bEbCoZbDjjl9wTxcygko1.jpg',
      'deskripsi':
          'Seorang dokter mempelajari ilmu mistis.'
    },
    {
      'judul': 'Thor: Ragnarok',
      'tahun': '2017',
      'kategori': 'Thor',
      'rating': '8.9',
      'poster':
          'https://image.tmdb.org/t/p/w500/rzRwTcFvttcN1ZpX2xv4j3tSdJu.jpg',
      'deskripsi':
          'Thor berusaha menyelamatkan Asgard.'
    },
    {
      'judul': 'Black Panther',
      'tahun': '2018',
      'kategori': 'Other',
      'rating': '7.3',
      'poster':
          'https://image.tmdb.org/t/p/w500/uxzzxijgPIY7slzFvMotPv8wjKA.jpg',
      'deskripsi':
          'TChalla kembali ke Wakanda sebagai raja.'
    },
    {
      'judul': 'Guardians of the Galaxy',
      'tahun': '2014',
      'kategori': 'Other',
      'rating': '8.0',
          'poster':
          'https://www.impawards.com/2014/posters/guardians_of_the_galaxy.jpg',
      'deskripsi':
          'Sekelompok petualang bersatu menyelamatkan galaksi.'
    },
    {
      'judul': 'Avengers: Doomsday',
      'tahun': '2026',
      'kategori': 'Avengers',
      'rating': 'Belum tersedia',
      'poster':
          'https://lumiere-a.akamaihd.net/v1/images/g_disneymovies_avengersdoomsday_dr_doom_6cc246af.jpeg?region=0%2C0%2C1300%2C730',
      'deskripsi':
          'Para pahlawan dari tiga semesta berbeda bersatu menghadapi ancaman besar yang mengancam seluruh kehidupan.'
    },
  ];

  List<Map<String, String>> get daftarFilm {
    return films.where((film) {
      final cocokCari = film['judul']!
          .toLowerCase()
          .contains(keyword.toLowerCase());

      final cocokKategori =
          kategori == 'All' || film['kategori'] == kategori;

      final cocokFavorit =
          halamanAktif != 2 || favorit.contains(film['judul']);

      return cocokCari && cocokKategori && cocokFavorit;
    }).toList();
  }

  void pilihHome() {
    setState(() {
      halamanAktif = 0;
      kategori = 'All';
      keyword = '';
      search.clear();
    });
    FocusScope.of(context).unfocus();
  }

  void pilihSearch() {
    setState(() {
      halamanAktif = 1;
    });
    FocusScope.of(context).requestFocus(searchFocus);
  }

  void pilihFavorite() {
    setState(() {
      halamanAktif = 2;
      kategori = 'All';
      keyword = '';
      search.clear();
    });
    FocusScope.of(context).unfocus();
  }

  void detailFilm(Map<String, String> film) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF252525),
        title: Text(film['judul']!),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.network(
                film['poster']!,
                height: 220,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.movie, size: 100),
              ),
              const SizedBox(height: 12),
              Text('Tahun: ${film['tahun']}'),
              Text(
                film['rating'] == 'Belum tersedia'
                    ? 'Rating: Belum tersedia'
                    : 'Rating: ${film['rating']} / 10',
              ),
              const SizedBox(height: 12),
              Text(film['deskripsi']!),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('TUTUP'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    search.dispose();
    searchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101010),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'MARVEL',
                        style: TextStyle(
                          color: merah,
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2,
                        ),
                      ),
                      const Text(
                        'FLIX',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          letterSpacing: 5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const CircleAvatar(
                    backgroundColor: Color(0xFF292929),
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                ],
              ),
            ),

            // SEARCH
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: TextField(
                controller: search,
                focusNode: searchFocus,
                onChanged: (value) {
                  setState(() {
                    keyword = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Cari film Marvel...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: const Color(0xFF292929),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // BANNER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.network(
                      films[3]['poster']!,
                      height: 140,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Container(
                    height: 140,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      gradient: LinearGradient(
                        begin: Alignment.bottomLeft,
                        end: Alignment.topRight,
                        colors: [
                          Colors.black.withOpacity(0.9),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 15,
                    bottom: 12,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'FEATURED MOVIE',
                          style: TextStyle(
                            color: merah,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          'AVENGERS: ENDGAME',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 7),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE62429),
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () => detailFilm(films[3]),
                          child: const Text('Lihat Detail'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // CATEGORY
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18),
              child: Text(
                'Kategori Film',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                children: [
                  'All',
                  'Avengers',
                  'Spider-Man',
                  'Iron Man',
                  'Thor',
                  'Other',
                ].map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(item),
                      selected: kategori == item,
                      selectedColor: merah,
                      backgroundColor: const Color(0xFF292929),
                      onSelected: (_) {
                        setState(() {
                          kategori = item;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 18),

            // MOVIE LIST TITLE
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    halamanAktif == 2
                        ? 'Favorite Movies'
                        : 'Popular Movies',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${daftarFilm.length} Film',
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // GRID MOVIE
            Expanded(
              child: daftarFilm.isEmpty
                  ? Center(
                      child: Text(
                        halamanAktif == 2
                            ? 'Belum ada film favorit'
                            : 'Film tidak ditemukan',
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 5,
                      ),
                      itemCount: daftarFilm.length,
                      gridDelegate:
                          SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount:
                            MediaQuery.of(context).size.width >= 1100
                                ? 6
                                : MediaQuery.of(context).size.width >= 700
                                    ? 5
                                    : 3,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 15,
                        childAspectRatio: 0.68,
                      ),
                      itemBuilder: (context, index) {
                        final film = daftarFilm[index];
                        final isFavorite =
                            favorit.contains(film['judul']);

                        return Card(
                          margin: EdgeInsets.zero,
                          color: const Color(0xFF101010),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: GestureDetector(
                            onTap: () => detailFilm(film),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Stack(
                                    children: [
                                      ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(10),
                                        child: Image.network(
                                          film['poster']!,
                                          width: double.infinity,
                                          height: double.infinity,
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, __, ___) =>
                                              Container(
                                            color: Colors.grey.shade900,
                                            child: const Center(
                                              child: Icon(Icons.movie),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        top: 5,
                                        right: 5,
                                        child: GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              if (isFavorite) {
                                                favorit.remove(
                                                    film['judul']);
                                              } else {
                                                favorit.add(
                                                    film['judul']!);
                                              }
                                            });
                                          },
                                          child: CircleAvatar(
                                            radius: 15,
                                            backgroundColor:
                                                Colors.black87,
                                            child: Icon(
                                              isFavorite
                                                  ? Icons.favorite
                                                  : Icons.favorite_border,
                                              color: isFavorite
                                                  ? merah
                                                  : Colors.white,
                                              size: 17,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  film['judul']!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                                Text(
                                  film['rating'] == 'Belum tersedia'
                                      ? film['tahun']!
                                      : '${film['tahun']}  ⭐ ${film['rating']}',
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 10,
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
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1C1C1C),
          border: Border(
            top: BorderSide(color: Colors.white12),
          ),
        ),
        child: SafeArea(
          child: SizedBox(
            height: 58,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // HOME
                _menuItem(
                  icon: Icons.home,
                  label: 'Home',
                  index: 0,
                  onTap: pilihHome,
                ),

                // SEARCH
                _menuItem(
                  icon: Icons.search,
                  label: 'Search',
                  index: 1,
                  onTap: pilihSearch,
                ),

                // FAVORITE
                _menuItem(
                  icon: Icons.favorite,
                  label: 'Favorite',
                  index: 2,
                  onTap: pilihFavorite,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _menuItem({
    required IconData icon,
    required String label,
    required int index,
    required VoidCallback onTap,
  }) {
    final bool aktif = halamanAktif == index;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: aktif ? merah : Colors.white70,
              size: 23,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: aktif ? merah : Colors.white70,
                fontSize: 10,
                fontWeight:
                    aktif ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}