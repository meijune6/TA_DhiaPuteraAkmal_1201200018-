import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/session_manager.dart';

class IdeaPage extends StatefulWidget {
  const IdeaPage({Key? key}) : super(key: key);

  @override
  State<IdeaPage> createState() => _IdeaPageState();
}

class _IdeaPageState extends State<IdeaPage> {
  @override
  Widget build(BuildContext context) {
    final categories = [
      'Semua',
      'Kuliner',
      'Jasa',
      'Retail',
      'Teknologi',
      'Lainnya',
    ];
    final selectedCategory = ValueNotifier(0);
    final allIdeas = [
      // Kuliner
      IdeaModel(
        image: 'assets/coffe.jpg',
        title: 'Kopi Susu Kekinian',
        owner: 'Budi Santoso',
        status: 'Menunggu Review',
        category: 'Kuliner',
        description:
            'Bisnis kopi susu kekinian dengan konsep modern dan harga terjangkau, menyasar anak muda di perkotaan.',
      ),
      IdeaModel(
        image: 'assets/laundry.jpg',
        title: 'Bakso Viral',
        owner: 'Siti Aminah',
        status: 'Disetujui',
        category: 'Kuliner',
        description:
            'Bakso dengan isian unik dan promosi viral di media sosial, cocok untuk pasar milenial.',
      ),
      // Jasa
      IdeaModel(
        image: 'assets/laundry.jpg',
        title: 'Laundry Online',
        owner: 'Dewi Lestari',
        status: 'Menunggu Review',
        category: 'Jasa',
        description:
            'Layanan laundry berbasis aplikasi, antar jemput pakaian pelanggan secara online.',
      ),
      IdeaModel(
        image: 'assets/boy.png',
        title: 'Jasa Titip Beli',
        owner: 'Rizky Pratama',
        status: 'Ditolak',
        category: 'Jasa',
        description:
            'Jasa titip beli barang dari luar kota/negeri, memudahkan konsumen mendapatkan produk incaran.',
      ),
      // Retail
      IdeaModel(
        image: 'assets/login.jpg',
        title: 'Toko Sembako Modern',
        owner: 'Andi Wijaya',
        status: 'Disetujui',
        category: 'Retail',
        description:
            'Toko sembako dengan sistem kasir digital dan layanan pesan antar untuk pelanggan sekitar.',
      ),
      IdeaModel(
        image: 'assets/coffe.jpg',
        title: 'Minimarket 24 Jam',
        owner: 'Lina Marlina',
        status: 'Menunggu Review',
        category: 'Retail',
        description:
            'Minimarket yang buka 24 jam dengan produk kebutuhan harian dan layanan self-service.',
      ),
      // Teknologi
      IdeaModel(
        image: 'assets/warnet.jpg',
        title: 'Warnet GAMING PRO MAX',
        owner: 'Adrian Arifin',
        status: 'Ditolak',
        category: 'Teknologi',
        description:
            'Warnet dengan fasilitas gaming kelas atas dan turnamen rutin untuk komunitas gamer.',
      ),
      IdeaModel(
        image: 'assets/boy.png',
        title: 'Aplikasi Absensi Online',
        owner: 'Putra Ramadhan',
        status: 'Disetujui',
        category: 'Teknologi',
        description:
            'Aplikasi absensi berbasis mobile dengan fitur lokasi dan laporan otomatis untuk perusahaan.',
      ),
      // Lainnya
      IdeaModel(
        image: 'assets/login.jpg',
        title: 'Bisnis Tanaman Hias',
        owner: 'Sari Dewi',
        status: 'Menunggu Review',
        category: 'Lainnya',
        description:
            'Menjual dan merawat tanaman hias langka, serta konsultasi perawatan untuk pelanggan.',
      ),
      IdeaModel(
        image: 'assets/laundry.jpg',
        title: 'Rental Kamera',
        owner: 'Fajar Nugraha',
        status: 'Disetujui',
        category: 'Lainnya',
        description:
            'Penyewaan kamera dan perlengkapan fotografi untuk kebutuhan event dan traveling.',
      ),
    ];
    final waitingIdeasAll = allIdeas
        .where((e) => e.status == 'Menunggu Review')
        .toList();
    final rejectedIdeasAll = allIdeas
        .where((e) => e.status == 'Ditolak')
        .toList();
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6F6),
      body: SafeArea(
        child: ValueListenableBuilder<int>(
          valueListenable: selectedCategory,
          builder: (context, selected, _) {
            List<IdeaModel> waitingIdeas;
            List<IdeaModel> rejectedIdeas;
            if (selected == 0) {
              waitingIdeas = waitingIdeasAll;
              rejectedIdeas = rejectedIdeasAll;
            } else {
              final selectedCat = categories[selected];
              waitingIdeas = waitingIdeasAll
                  .where((e) => e.category == selectedCat)
                  .toList();
              rejectedIdeas = rejectedIdeasAll
                  .where((e) => e.category == selectedCat)
                  .toList();
            }
            return ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.red[100],
                        child: Icon(Icons.person, color: Colors.red[700]),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FutureBuilder<String?>(
                          future: SessionManager.getName(),
                          builder: (context, snapshot) {
                            final name = snapshot.data ?? 'Konsultan';
                            return Text(
                              'Selamat datang $name!',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            );
                          },
                        ),
                      ),
                      Icon(Icons.notifications_none, color: Colors.red[700]),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  height: 38,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, i) => GestureDetector(
                      onTap: () => selectedCategory.value = i,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: selected == i ? Colors.red[700] : Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: Colors.red[100]!),
                          boxShadow: selected == i
                              ? [
                                  BoxShadow(
                                    color: Colors.red.withOpacity(0.08),
                                    blurRadius: 8,
                                    offset: Offset(0, 2),
                                  ),
                                ]
                              : [],
                        ),
                        child: Text(
                          categories[i],
                          style: GoogleFonts.poppins(
                            color: selected == i
                                ? Colors.white
                                : Colors.red[700],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                if (waitingIdeas.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    child: Text(
                      'Menunggu Review',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.orange[800],
                      ),
                    ),
                  ),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: waitingIdeas.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 18),
                    itemBuilder: (context, i) {
                      final idea = waitingIdeas[i];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => IdeaDetailPage(idea: idea),
                            ),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(14),
                                child: Image.asset(
                                  idea.image,
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        idea.title,
                                        style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.person,
                                            size: 15,
                                            color: Colors.red[700],
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            idea.owner,
                                            style: GoogleFonts.poppins(
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.orange[50],
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Text(
                                          idea.status,
                                          style: GoogleFonts.poppins(
                                            fontSize: 11,
                                            color: Colors.orange[700],
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Icon(Icons.chevron_right, color: Colors.black26),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
                if (rejectedIdeas.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    child: Text(
                      'Ditolak',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.red[700],
                      ),
                    ),
                  ),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: rejectedIdeas.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 18),
                    itemBuilder: (context, i) {
                      final idea = rejectedIdeas[i];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => IdeaDetailPage(idea: idea),
                            ),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(14),
                                child: Image.asset(
                                  idea.image,
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        idea.title,
                                        style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.person,
                                            size: 15,
                                            color: Colors.red[700],
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            idea.owner,
                                            style: GoogleFonts.poppins(
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.red[50],
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Text(
                                          idea.status,
                                          style: GoogleFonts.poppins(
                                            fontSize: 11,
                                            color: Colors.red[700],
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Icon(Icons.chevron_right, color: Colors.black26),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class IdeaModel {
  final String image;
  final String title;
  final String owner;
  final String status;
  final String category;
  final String description;
  const IdeaModel({
    required this.image,
    required this.title,
    required this.owner,
    required this.status,
    required this.category,
    required this.description,
  });
}

class IdeaDetailPage extends StatefulWidget {
  final IdeaModel idea;
  const IdeaDetailPage({Key? key, required this.idea}) : super(key: key);

  @override
  State<IdeaDetailPage> createState() => _IdeaDetailPageState();
}

class _IdeaDetailPageState extends State<IdeaDetailPage> {
  void _showTopNotification(String message, {Color? bgColor}) {
    final overlay = Overlay.of(context, rootOverlay: true);
    if (overlay == null) return;

    final entry = OverlayEntry(
      builder: (_) => Positioned(
        top: MediaQuery.of(context).padding.top + 12,
        left: 16,
        right: 16,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: bgColor ?? Colors.green,
              borderRadius: BorderRadius.circular(14),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.check_circle_outline, color: Colors.white),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    message,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    overlay.insert(entry);
    Future.delayed(const Duration(seconds: 2), () => entry.remove());
  }

  Future<void> _confirmAction({
    required String actionLabel,
    required String successText,
    required Color color,
  }) async {
    final ok = await showDialog<bool>(
      context: context,
      useRootNavigator: true,
      builder: (ctx) => AlertDialog(
        title: Text(
          'Konfirmasi',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        content: Text(
          'Apakah kamu yakin ingin $actionLabel ide ini?',
          style: GoogleFonts.poppins(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              'Cancel',
              style: GoogleFonts.poppins(color: Colors.grey[700]),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              foregroundColor: Colors.white,
            ),
            child: Text(
              'OK',
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );

    if (ok == true) {
      _showTopNotification(successText, bgColor: color);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6F6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.red),
        title: Text(
          'Detail Ide',
          style: GoogleFonts.poppins(
            color: Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Image.asset(
            widget.idea.image,
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 12,
                    offset: Offset(0, -4),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.idea.title,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.person, size: 18, color: Colors.red[700]),
                        const SizedBox(width: 8),
                        Text(
                          widget.idea.owner,
                          style: GoogleFonts.poppins(fontSize: 14),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      widget.idea.description,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Icon(Icons.category, color: Colors.red[700], size: 18),
                        const SizedBox(width: 8),
                        Text(
                          widget.idea.category,
                          style: GoogleFonts.poppins(fontSize: 13),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.verified, color: Colors.red[700], size: 18),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: widget.idea.status == 'Disetujui'
                                ? Colors.green[50]
                                : widget.idea.status == 'Ditolak'
                                ? Colors.red[50]
                                : Colors.orange[50],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            widget.idea.status,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: widget.idea.status == 'Disetujui'
                                  ? Colors.green[700]
                                  : widget.idea.status == 'Ditolak'
                                  ? Colors.red[700]
                                  : Colors.orange[700],
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  _confirmAction(
                    actionLabel: 'menerima',
                    successText: 'Berhasil Menerima Ide',
                    color: Colors.green[600]!,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[600],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(
                  'Terima Ide',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  _confirmAction(
                    actionLabel: 'evaluasi',
                    successText: 'Berhasil Evaluasi Ide',
                    color: Colors.orange[600]!,
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange[600],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(
                  'Evaluasi',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  _confirmAction(
                    actionLabel: 'menolak',
                    successText: 'Berhasil Menolak Ide',
                    color: Colors.red[600]!,
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red[600],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(
                  'Tolak',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}