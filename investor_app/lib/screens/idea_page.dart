import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class IdeaPage extends StatelessWidget {
  const IdeaPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ideas = [
      IdeaModel(
        image: 'assets/coffe.jpg',
        title: 'Kopi Susu Kekinian',
        description: 'Bisnis kopi susu kekinian dengan konsep modern dan harga terjangkau, menyasar pasar milenial.',
        owner: 'Budi Santoso',
        estimate: 25000000,
        proposalUrl: 'https://example.com/proposal_kopi.pdf',
      ),
      IdeaModel(
        image: 'assets/laundry.jpg',
        title: 'Laundry Online',
        description: 'Aplikasi laundry online yang memudahkan UMKM laundry menerima order dan pembayaran digital.',
        owner: 'Siti Aminah',
        estimate: 15000000,
        proposalUrl: 'https://example.com/proposal_laundry.pdf',
      ),
      IdeaModel(
        image: 'assets/warnet.jpg',
        title: 'Warnet GAMING PRO MAX',
        description: 'Warnet gaming dengan konsep modern dan harga terjangkau, menyasar pasar milenial.',
        owner: 'Adrian Arifin',
        estimate: 15000000,
        proposalUrl: 'https://example.com/proposal_warnet.pdf',
      ),
    ];
    return Scaffold(
      backgroundColor: const Color(0xFFF6FDF6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: Text('List Ide UMKM', style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold)),
        iconTheme: IconThemeData(color: Colors.black),
        automaticallyImplyLeading: false,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(18),
        itemCount: ideas.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, i) {
          final idea = ideas[i];
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => IdeaDetailPage(idea: idea),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(
                      idea.image,
                      width: 90,
                      height: 90,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(idea.title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(height: 6),
                          Text(idea.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: GoogleFonts.poppins(fontSize: 13, color: Colors.black54)),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(Icons.person, size: 16, color: Colors.green[700]),
                              const SizedBox(width: 6),
                              Text(idea.owner, style: GoogleFonts.poppins(fontSize: 12)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.attach_money, size: 16, color: Colors.green[700]),
                              const SizedBox(width: 6),
                              Text('Rp ${idea.estimate.toString()}', style: GoogleFonts.poppins(fontSize: 12)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class IdeaModel {
  final String image;
  final String title;
  final String description;
  final String owner;
  final int estimate;
  final String proposalUrl;
  const IdeaModel({
    required this.image,
    required this.title,
    required this.description,
    required this.owner,
    required this.estimate,
    required this.proposalUrl,
  });
}

class IdeaDetailPage extends StatelessWidget {
  final IdeaModel idea;
  const IdeaDetailPage({required this.idea, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color(0xFFF6FDF6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: Text('Detail Ide', style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold)),
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(32),
              bottomRight: Radius.circular(32),
            ),
            child: Image.asset(
              idea.image,
              width: double.infinity,
              height: size.height * 0.28,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 18),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Text(idea.title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 22)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.person, size: 18, color: Colors.green[700]),
                    const SizedBox(width: 8),
                    Text(idea.owner, style: GoogleFonts.poppins(fontSize: 14)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.attach_money, size: 18, color: Colors.green[700]),
                    const SizedBox(width: 8),
                    Text('Estimasi Dana: Rp ${idea.estimate}', style: GoogleFonts.poppins(fontSize: 14)),
                  ],
                ),
                const SizedBox(height: 18),
                Text(idea.description, style: GoogleFonts.poppins(fontSize: 15, color: Colors.black87)),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Icon(Icons.file_present, color: Colors.green[700]),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        // TODO: Implementasi download proposal
                      },
                      child: Text('Download Proposal', style: GoogleFonts.poppins(fontSize: 14, color: Colors.green[800], decoration: TextDecoration.underline)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: Colors.white,
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: Navigasi ke chat
                },
                icon: Icon(Icons.chat_bubble_outline),
                label: Text('Chat'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.green[700],
                  side: BorderSide(color: Colors.green, width: 2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                      title: Text('Konfirmasi', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                      content: Text('Apakah yakin ingin berinvestasi?', style: GoogleFonts.poppins()),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text('Tidak', style: GoogleFonts.poppins(color: Colors.green[700])),
                        ),
                        ElevatedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green[700],
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: Text('Ya', style: GoogleFonts.poppins()),
                        ),
                      ],
                    ),
                  );
                },
                icon: Icon(Icons.attach_money),
                label: Text('Investasikan'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[700],
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
} 