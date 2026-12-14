import 'package:flutter/material.dart';

void main() {
  runApp(const MurimVaultApp());
}

// ============================================================
// MURIMVAULT - THEME
// ============================================================

const bg = Color(0xFF101319);
const surface = Color(0xFF1B2029);
const surfaceLight = Color(0xFF252C37);
const gold = Color(0xFFD4AD70);
const muted = Color(0xFF9AA3AE);
const white = Color(0xFFF4F2ED);
const red = Color(0xFFAD4949);

class MurimVaultApp extends StatelessWidget {
  const MurimVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MurimVault',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: gold,
          surface: surface,
        ),
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const MainNavigation(),
    );
  }
}

// ============================================================
// DATA MODELS
// ============================================================

class Manhwa {
  final String title;
  final String author;
  final String genre;
  final String synopsis;
  final String status;
  final String color;
  final int chapters;
  final String? imagePath;
  bool favorite;
  int lastChapter;
  bool inLibrary;

  Manhwa({
    required this.title,
    required this.author,
    required this.genre,
    required this.synopsis,
    required this.status,
    required this.color,
    required this.chapters,
    this.imagePath,
    this.favorite = false,
    this.lastChapter = 0,
    this.inLibrary = false,
  });

  Color get coverColor {
    switch (color) {
      case 'red':
        return const Color(0xFF873F43);
      case 'blue':
        return const Color(0xFF354D70);
      case 'green':
        return const Color(0xFF3D6254);
      case 'purple':
        return const Color(0xFF625075);
      case 'brown':
        return const Color(0xFF76563E);
      default:
        return const Color(0xFF39404C);
    }
  }
}

final List<Manhwa> manhwaList = [
  Manhwa(
    title: 'Return of the Mount Hua Sect',
    author: 'Biga',
    genre: 'Murim',
    synopsis:
        'After dying in battle, the legendary Plum Blossom Sword Saint awakens in a future generation. He returns to rebuild his fallen sect and restore its former glory.',
    status: 'Ongoing',
    color: 'red',
    chapters: 120,
    imagePath: 'assets/image/mount_hua.jpg',
    inLibrary: true,
    lastChapter: 15,
  ),
  Manhwa(
    title: 'Nano Machine',
    author: 'Han Jung Wol',
    genre: 'Murim',
    synopsis:
        'An unexpected encounter gives a young martial artist a mysterious technology that changes his destiny in the dangerous world of martial arts.',
    status: 'Ongoing',
    color: 'blue',
    chapters: 240,
    imagePath: 'assets/image/nano_machine.jpg',
    inLibrary: true,
    lastChapter: 28,
  ),
  Manhwa(
    title: 'Legend of the Northern Blade',
    author: 'Woo-Gak',
    genre: 'Martial Arts',
    synopsis:
        'The son of a fallen martial arts sect leader begins a journey of revenge and redemption while uncovering the truth behind his father’s downfall.',
    status: 'Completed',
    color: 'green',
    chapters: 202,
    imagePath: 'assets/image/northern_blade.jpg',
    inLibrary: true,
    lastChapter: 42,
  ),
  Manhwa(
    title: 'The Heavenly Demon',
    author: 'Various Authors',
    genre: 'Cultivation',
    synopsis:
        'A powerful martial artist finds himself in a new era and must navigate a world filled with rival sects, powerful enemies, and hidden ambitions.',
    status: 'Ongoing',
    color: 'purple',
    chapters: 85,
    imagePath: 'assets/image/heavenly_demon.jpg',
  ),
  Manhwa(
    title: 'Return of the Crazy Demon',
    author: 'Jin Namsung',
    genre: 'Murim',
    synopsis:
        'A notorious martial artist gets another chance at life and uses his unpredictable personality to challenge the martial world.',
    status: 'Ongoing',
    color: 'brown',
    chapters: 110,
    imagePath: 'assets/image/crazy_demon.jpg',
  ),
  Manhwa(
    title: 'Infinite Leveling: Murim',
    author: 'Gonbul',
    genre: 'Cultivation',
    synopsis:
        'A warrior receives a mysterious system that allows him to grow stronger through challenges and training in the Murim world.',
    status: 'Ongoing',
    color: 'blue',
    chapters: 140,
    imagePath: 'assets/image/infinite_leveling.jpg',
  ),
  Manhwa(
    title: 'Chronicles of the Demon Faction',
    author: 'Unknown',
    genre: 'Regression',
    synopsis:
        'A warrior enters a dangerous world of factions, political conflicts, and martial power.',
    status: 'Ongoing',
    color: 'red',
    chapters: 75,
    imagePath: 'assets/image/demon_faction.jpg',
  ),
  Manhwa(
    title: 'The Scholar’s Reincarnation',
    author: 'Sangsan',
    genre: 'Fantasy',
    synopsis:
        'A powerful warrior is reborn into a peaceful family and discovers that his new life holds unexpected challenges.',
    status: 'Completed',
    color: 'green',
    chapters: 180,
    imagePath: 'assets/image/scholars_reincarnation.jpg',
  ),
];

class Chapter {
  final int number;
  final String title;

  const Chapter(this.number, this.title);
}

final List<Chapter> demoChapters = List.generate(
  30,
  (index) => Chapter(
    index + 1,
    index == 0 ? 'The Beginning' : 'The Path of the Sword ${index + 1}',
  ),
);

// ============================================================
// MAIN NAVIGATION
// ============================================================

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int currentIndex = 0;
  String searchQuery = '';
  String selectedGenre = 'All';

  final List<String> genres = [
    'All',
    'Murim',
    'Cultivation',
    'Martial Arts',
    'Regression',
    'Fantasy',
  ];

  List<Manhwa> get filteredManhwa {
    return manhwaList.where((m) {
      final matchesGenre =
          selectedGenre == 'All' || m.genre == selectedGenre;

      final query = searchQuery.toLowerCase();
      final matchesSearch =
          m.title.toLowerCase().contains(query) ||
          m.author.toLowerCase().contains(query);

      return matchesGenre && matchesSearch;
    }).toList();
  }

  void refresh() {
    setState(() {});
  }

  void openDetails(Manhwa manhwa) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailsPage(
          manhwa: manhwa,
          onChanged: refresh,
          onRead: (chapter) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ReaderPage(
                  manhwa: manhwa,
                  chapter: chapter,
                  onProgress: (number) {
                    manhwa.lastChapter = number;
                    refresh();
                  },
                ),
              ),
            );
          },
        ),
      ),
    ).then((_) => refresh());
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      buildHome(),
      buildDiscover(),
      buildLibrary(),
      buildHistory(),
      buildSettings(),
    ];

    return Scaffold(
      body: SafeArea(child: pages[currentIndex]),
      bottomNavigationBar: NavigationBar(
        backgroundColor: surface,
        indicatorColor: gold.withOpacity(0.18),
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          setState(() => currentIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Discover',
          ),
          NavigationDestination(
            icon: Icon(Icons.library_books_outlined),
            selectedIcon: Icon(Icons.library_books),
            label: 'Library',
          ),
          NavigationDestination(
            icon: Icon(Icons.history),
            selectedIcon: Icon(Icons.history),
            label: 'History',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // HOME PAGE
  // ==========================================================

  Widget buildHome() {
    final library = manhwaList.where((m) => m.inLibrary).toList();
    final recent = manhwaList.where((m) => m.lastChapter > 0).toList();

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'THE WORLD OF MURIM',
                  style: TextStyle(
                    color: gold,
                    fontSize: 10,
                    letterSpacing: 2.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'MurimVault',
                  style: TextStyle(
                    color: white,
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            IconButton(
              onPressed: () => setState(() => currentIndex = 1),
              icon: const Icon(Icons.search, color: gold, size: 27),
            ),
          ],
        ),
        const SizedBox(height: 23),

        Container(
          height: 205,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF503C3A), Color(0xFF1A202B)],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Text(
                    'FEATURED MANHWA',
                    style: TextStyle(
                      color: gold,
                      letterSpacing: 2,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'RETURN OF THE\nMOUNT HUA SECT',
                    style: TextStyle(
                      color: white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 7),
                  Text(
                    'A legendary swordsman returns.',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
              SizedBox(
                height: 35,
                child: ElevatedButton(
                  onPressed: () => openDetails(manhwaList[0]),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: gold,
                    foregroundColor: bg,
                  ),
                  child: const Text('Read Now'),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 25),

        const SectionTitle(
          title: 'Continue Reading',
          subtitle: 'Return to your last adventure',
        ),
        const SizedBox(height: 13),

        if (recent.isEmpty)
          const EmptyMessage(message: 'Your reading history will appear here.')
        else
          ...recent.map((m) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(9),
                  tileColor: surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13),
                  ),
                  leading: ManhwaCover(manhwa: m, width: 48, height: 65),
                  title: Text(m.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('Chapter ${m.lastChapter}'),
                  trailing: const Icon(Icons.play_circle_outline, color: gold),
                  onTap: () {
                    openDetails(m);
                  },
                ),
              )),

        const SizedBox(height: 25),

        SectionTitle(
          title: 'Your Library',
          subtitle: '${library.length} titles saved',
          action: 'See all',
          onAction: () => setState(() => currentIndex = 2),
        ),
        const SizedBox(height: 13),
        SizedBox(
          height: 225,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: library.length,
            separatorBuilder: (_, __) => const SizedBox(width: 13),
            itemBuilder: (_, index) {
              return SizedBox(
                width: 118,
                child: ManhwaTile(
                  manhwa: library[index],
                  onTap: () => openDetails(library[index]),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 25),

        const SectionTitle(
          title: 'Popular in Murim',
          subtitle: 'Stories from the martial world',
        ),
        const SizedBox(height: 13),
        ...manhwaList.take(5).map(
          (m) => ManhwaListTile(
            manhwa: m,
            onTap: () => openDetails(m),
          ),
        ),
      ],
    );
  }

  // ==========================================================
  // DISCOVER PAGE
  // ==========================================================

  Widget buildDiscover() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const SectionTitle(
          title: 'Discover',
          subtitle: 'Find your next legendary adventure.',
        ),
        const SizedBox(height: 20),
        TextField(
          onChanged: (value) => setState(() => searchQuery = value),
          decoration: InputDecoration(
            hintText: 'Search manhwa or author...',
            prefixIcon: const Icon(Icons.search, color: gold),
            filled: true,
            fillColor: surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'GENRES',
          style: TextStyle(
            color: gold,
            letterSpacing: 2,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: genres.map((genre) {
            final selected = selectedGenre == genre;
            return ChoiceChip(
              label: Text(genre),
              selected: selected,
              selectedColor: gold,
              backgroundColor: surface,
              labelStyle: TextStyle(
                color: selected ? bg : white,
                fontSize: 11,
              ),
              onSelected: (_) => setState(() => selectedGenre = genre),
            );
          }).toList(),
        ),
        const SizedBox(height: 23),
        Text(
          '${filteredManhwa.length} TITLES FOUND',
          style: const TextStyle(
            color: muted,
            fontSize: 11,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 14),
        if (filteredManhwa.isEmpty)
          const EmptyMessage(message: 'No manhwa found.')
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredManhwa.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.62,
              crossAxisSpacing: 14,
              mainAxisSpacing: 17,
            ),
            itemBuilder: (_, index) {
              final m = filteredManhwa[index];
              return ManhwaTile(
                manhwa: m,
                onTap: () => openDetails(m),
              );
            },
          ),
      ],
    );
  }

  // ==========================================================
  // LIBRARY PAGE
  // ==========================================================

  Widget buildLibrary() {
    final library = manhwaList.where((m) => m.inLibrary).toList();

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const SectionTitle(
          title: 'My Library',
          subtitle: 'Your personal collection.',
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            Expanded(child: countCard('Saved', '${library.length}')),
            const SizedBox(width: 10),
            Expanded(
              child: countCard(
                'Reading',
                '${library.where((m) => m.lastChapter > 0).length}',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: countCard(
                'Favorites',
                '${library.where((m) => m.favorite).length}',
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        if (library.isEmpty)
          const EmptyMessage(message: 'Add manhwa to start your collection.')
        else
          ...library.map(
            (m) => ManhwaListTile(
              manhwa: m,
              onTap: () => openDetails(m),
            ),
          ),
      ],
    );
  }

  Widget countCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: gold,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(title, style: const TextStyle(color: muted, fontSize: 11)),
        ],
      ),
    );
  }

  // ==========================================================
  // HISTORY PAGE
  // ==========================================================

  Widget buildHistory() {
    final history = manhwaList.where((m) => m.lastChapter > 0).toList();

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const SectionTitle(
          title: 'Reading History',
          subtitle: 'Pick up where you left off.',
        ),
        const SizedBox(height: 22),
        if (history.isEmpty)
          const EmptyMessage(message: 'You have not read any chapters yet.')
        else
          ...history.map(
            (m) => ManhwaListTile(
              manhwa: m,
              onTap: () => openDetails(m),
            ),
          ),
      ],
    );
  }

  // ==========================================================
  // SETTINGS PAGE
  // ==========================================================

  Widget buildSettings() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const SectionTitle(
          title: 'Settings',
          subtitle: 'Customize your reading experience.',
        ),
        const SizedBox(height: 25),
        const CircleAvatar(
          radius: 38,
          backgroundColor: surfaceLight,
          child: Icon(Icons.person, color: gold, size: 40),
        ),
        const SizedBox(height: 12),
        const Center(
          child: Text(
            'Murim Reader',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
        ),
        const Center(
          child: Text('Welcome to MurimVault',
              style: TextStyle(color: muted, fontSize: 12)),
        ),
        const SizedBox(height: 30),
        settingTile(Icons.palette_outlined, 'Appearance', 'Dark theme'),
        settingTile(Icons.chrome_reader_mode_outlined, 'Reader Mode',
            'Vertical scrolling'),
        settingTile(Icons.image_outlined, 'Reader Display',
            'Demo chapter panels'),
        settingTile(Icons.history, 'Reading History',
            'Track your last chapter'),
        settingTile(Icons.info_outline, 'About MurimVault',
            'Version 1.0.0'),
        const SizedBox(height: 25),
        const Center(
          child: Text(
            'MURIMVAULT • VERSION 1.0.0',
            style: TextStyle(color: muted, fontSize: 10, letterSpacing: 1),
          ),
        ),
      ],
    );
  }

  Widget settingTile(IconData icon, String title, String subtitle) {
    return Card(
      color: surface,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 9),
      child: ListTile(
        leading: Icon(icon, color: gold),
        title: Text(title, style: const TextStyle(fontSize: 14)),
        subtitle: Text(subtitle,
            style: const TextStyle(color: muted, fontSize: 11)),
        trailing: const Icon(Icons.chevron_right, color: muted),
      ),
    );
  }
}

// ============================================================
// SHARED UI COMPONENTS
// ============================================================

class SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? action;
  final VoidCallback? onAction;

  const SectionTitle({
    super.key,
    required this.title,
    required this.subtitle,
    this.action,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(subtitle,
                  style: const TextStyle(color: muted, fontSize: 12)),
            ],
          ),
        ),
        if (action != null)
          TextButton(
            onPressed: onAction,
            child: Text(action!,
                style: const TextStyle(color: gold, fontSize: 11)),
          ),
      ],
    );
  }
}

class EmptyMessage extends StatelessWidget {
  final String message;

  const EmptyMessage({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(35),
      child: Column(
        children: [
          const Icon(Icons.auto_stories, size: 45, color: gold),
          const SizedBox(height: 12),
          Text(message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: muted)),
        ],
      ),
    );
  }
}

// ============================================================
// MANHWA COVER
// ============================================================

class ManhwaCover extends StatelessWidget {
  final Manhwa manhwa;
  final double width;
  final double height;

  const ManhwaCover({
    super.key,
    required this.manhwa,
    this.width = 115,
    this.height = 165,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [manhwa.coverColor, bg],
        ),
        border: Border.all(color: Colors.white10),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(7),
        child: manhwa.imagePath != null
            ? Image.asset(
                manhwa.imagePath!,
                width: width,
                height: height,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _buildFallbackCover(),
              )
            : _buildFallbackCover(),
      ),
    );
  }

  Widget _buildFallbackCover() {
    return Padding(
      padding: const EdgeInsets.all(9),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.bolt, color: gold, size: 30),
          const SizedBox(height: 10),
          Text(
            manhwa.title.toUpperCase(),
            textAlign: TextAlign.center,
            maxLines: 5,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: white,
              fontSize: 12,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.5,
            ),
          ),
          const Spacer(),
          Container(width: 35, height: 2, color: gold),
          const SizedBox(height: 8),
          Text(
            manhwa.genre.toUpperCase(),
            style: const TextStyle(
              color: gold,
              fontSize: 8,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }
}

class ManhwaTile extends StatelessWidget {
  final Manhwa manhwa;
  final VoidCallback onTap;

  const ManhwaTile({
    super.key,
    required this.manhwa,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SizedBox.expand(
              child: ManhwaCover(manhwa: manhwa),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            manhwa.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            manhwa.genre,
            style: const TextStyle(color: gold, fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class ManhwaListTile extends StatelessWidget {
  final Manhwa manhwa;
  final VoidCallback onTap;

  const ManhwaListTile({
    super.key,
    required this.manhwa,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: surface,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        leading: ManhwaCover(
          manhwa: manhwa,
          width: 54,
          height: 72,
        ),
        title: Text(
          manhwa.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: white,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          '${manhwa.genre} • ${manhwa.chapters} Chapters\n${manhwa.lastChapter > 0 ? 'Last read: Chapter ${manhwa.lastChapter}' : manhwa.status}',
          style: const TextStyle(color: muted, fontSize: 10, height: 1.6),
        ),
        trailing: const Icon(Icons.chevron_right, color: gold),
        onTap: onTap,
      ),
    );
  }
}

// ============================================================
// MANHWA DETAILS PAGE
// ============================================================

class DetailsPage extends StatelessWidget {
  final Manhwa manhwa;
  final VoidCallback onChanged;
  final void Function(int chapter) onRead;

  const DetailsPage({
    super.key,
    required this.manhwa,
    required this.onChanged,
    required this.onRead,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        title: const Text('Manhwa Details'),
        actions: [
          IconButton(
            onPressed: () {
              manhwa.favorite = !manhwa.favorite;
              manhwa.inLibrary = true;
              onChanged();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    manhwa.favorite
                        ? 'Added to favorites'
                        : 'Removed from favorites',
                  ),
                ),
              );
            },
            icon: Icon(
              manhwa.favorite ? Icons.favorite : Icons.favorite_border,
              color: manhwa.favorite ? red : gold,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: ManhwaCover(
              manhwa: manhwa,
              width: 165,
              height: 225,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            manhwa.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: white,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            'Author: ${manhwa.author}',
            textAlign: TextAlign.center,
            style: const TextStyle(color: muted),
          ),
          const SizedBox(height: 13),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 7,
            children: [
              tag(manhwa.genre),
              tag(manhwa.status),
              tag('${manhwa.chapters} Chapters'),
            ],
          ),
          const SizedBox(height: 25),
          const Text(
            'SYNOPSIS',
            style: TextStyle(
              color: gold,
              letterSpacing: 2,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            manhwa.synopsis,
            style: const TextStyle(color: muted, height: 1.7),
          ),
          const SizedBox(height: 25),
          SizedBox(
            height: 48,
            child: ElevatedButton.icon(
              onPressed: () {
                manhwa.inLibrary = true;
                onChanged();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Added to your library')),
                );
              },
              icon: const Icon(Icons.library_add),
              label: Text(
                manhwa.inLibrary ? 'Saved in My Library' : 'Add to Library',
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: gold,
                foregroundColor: bg,
              ),
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'CHAPTERS',
            style: TextStyle(
              color: gold,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 10),
          ...List.generate(manhwa.chapters.clamp(0, 30), (index) {
            final number = index + 1;
            return Card(
              color: surface,
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 7),
              child: ListTile(
                leading: const Icon(Icons.menu_book, color: gold),
                title: Text(
                  'Chapter $number',
                  style: const TextStyle(color: white, fontSize: 13),
                ),
                subtitle: Text(
                  number == 1 ? 'The Beginning' : 'Chapter $number',
                  style: const TextStyle(color: muted, fontSize: 11),
                ),
                trailing: Icon(
                  number <= manhwa.lastChapter
                      ? Icons.check_circle
                      : Icons.play_circle_outline,
                  color: number <= manhwa.lastChapter ? gold : muted,
                ),
                onTap: () {
                  manhwa.inLibrary = true;
                  onChanged();
                  onRead(number);
                },
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget tag(String text) {
    return Chip(
      backgroundColor: surfaceLight,
      label: Text(
        text,
        style: const TextStyle(color: gold, fontSize: 10),
      ),
    );
  }
}

// ============================================================
// VERTICAL MANHWA READER
// ============================================================

class ReaderPage extends StatefulWidget {
  final Manhwa manhwa;
  final int chapter;
  final void Function(int number) onProgress;

  const ReaderPage({
    super.key,
    required this.manhwa,
    required this.chapter,
    required this.onProgress,
  });

  @override
  State<ReaderPage> createState() => _ReaderPageState();
}

class _ReaderPageState extends State<ReaderPage> {
  bool showControls = true;
  late int currentChapter;

  @override
  void initState() {
    super.initState();
    currentChapter = widget.chapter;
    widget.onProgress(currentChapter);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            GestureDetector(
              onTap: () {
                setState(() => showControls = !showControls);
              },
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  const SizedBox(height: 12),
                  Text(
                    widget.manhwa.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: gold,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Chapter $currentChapter',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: muted, fontSize: 11),
                  ),
                  const SizedBox(height: 18),
                  const DemoComicPanel(
                    title: 'THE WORLD OF MURIM',
                    dialogue:
                        'In this world, strength is the only language everyone understands.',
                    number: '01',
                    height: 420,
                    color: Color(0xFF263443),
                  ),
                  const DemoComicPanel(
                    title: 'A NEW BEGINNING',
                    dialogue:
                        'The martial world has changed... but my resolve remains the same.',
                    number: '02',
                    height: 470,
                    color: Color(0xFF513E3D),
                  ),
                  const DemoComicPanel(
                    title: 'THE PATH OF THE SWORD',
                    dialogue:
                        'A single sword. A thousand enemies. I will not retreat.',
                    number: '03',
                    height: 500,
                    color: Color(0xFF354F46),
                  ),
                  const DemoComicPanel(
                    title: 'UNSHAKEN RESOLVE',
                    dialogue:
                        'This time, I will protect everything that was once lost.',
                    number: '04',
                    height: 450,
                    color: Color(0xFF51445E),
                  ),
                  const SizedBox(height: 35),
                  const Text(
                    'END OF DEMO CHAPTER',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: gold,
                      letterSpacing: 3,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 25),
                  Padding(
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: currentChapter > 1
                                ? () => changeChapter(-1)
                                : null,
                            child: const Text('Previous'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => changeChapter(1),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: gold,
                              foregroundColor: bg,
                            ),
                            child: const Text('Next Chapter'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            if (showControls)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  color: bg.withOpacity(0.95),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back, color: white),
                      ),
                      Expanded(
                        child: Text(
                          '${widget.manhwa.title} • Chapter $currentChapter',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() => showControls = false);
                        },
                        icon: const Icon(Icons.fullscreen, color: gold),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void changeChapter(int direction) {
    final next = currentChapter + direction;

    if (next < 1 || next > widget.manhwa.chapters) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No more chapters available.')),
      );
      return;
    }

    setState(() {
      currentChapter = next;
      showControls = true;
    });

    widget.onProgress(currentChapter);
  }
}

// ============================================================
// DEMO COMIC PANEL
// Original illustrative placeholders, not published manhwa art.
// ============================================================

class DemoComicPanel extends StatelessWidget {
  final String title;
  final String dialogue;
  final String number;
  final double height;
  final Color color;

  const DemoComicPanel({
    super.key,
    required this.title,
    required this.dialogue,
    required this.number,
    required this.height,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      margin: const EdgeInsets.only(bottom: 3),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            color,
            Colors.black,
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 30,
            left: 20,
            child: Text(
              number,
              style: TextStyle(
                color: gold.withOpacity(0.5),
                fontSize: 45,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 28),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: white,
                      fontSize: 25,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 35),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.94),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    dialogue,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.black87,
                      fontSize: 14,
                      height: 1.5,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}