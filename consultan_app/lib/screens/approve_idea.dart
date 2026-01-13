import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ApproveIdeaPage extends StatelessWidget {
  const ApproveIdeaPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final approvedIdeas = [
      ApproveIdeaModel(
        image: 'assets/laundry.jpg',
        title: 'Bakso Viral',
        owner: 'Siti Aminah',
        status: 'Disetujui',
        category: 'Kuliner',
        description: 'Bakso dengan isian unik dan promosi viral di media sosial, cocok untuk pasar milenial.',
        konsultan: 'Dewi Lestari',
        investor: 'PT. Modal Ventura',
      ),
      ApproveIdeaModel(
        image: 'assets/login.jpg',
        title: 'Toko Sembako Modern',
        owner: 'Andi Wijaya',
        status: 'Disetujui',
        category: 'Retail',
        description: 'Toko sembako dengan sistem kasir digital dan layanan pesan antar untuk pelanggan sekitar.',
        konsultan: 'Budi Santoso',
        investor: null,
      ),
      ApproveIdeaModel(
        image: 'assets/boy.png',
        title: 'Aplikasi Absensi Online',
        owner: 'Putra Ramadhan',
        status: 'Disetujui',
        category: 'Teknologi',
        description: 'Aplikasi absensi berbasis mobile dengan fitur lokasi dan laporan otomatis untuk perusahaan.',
        konsultan: 'Sari Dewi',
        investor: 'PT. Digital Nusantara',
      ),
      ApproveIdeaModel(
        image: 'assets/laundry.jpg',
        title: 'Rental Kamera',
        owner: 'Fajar Nugraha',
        status: 'Disetujui',
        category: 'Lainnya',
        description: 'Penyewaan kamera dan perlengkapan fotografi untuk kebutuhan event dan traveling.',
        konsultan: 'Andi Wijaya',
        investor: null,
      ),
    ];
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6F6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.red),
        title: Text('Approve Idea', style: GoogleFonts.poppins(color: Colors.red, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
        itemCount: approvedIdeas.length,
        separatorBuilder: (_, __) => const SizedBox(height: 18),
        itemBuilder: (context, i) {
          final idea = approvedIdeas[i];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ApproveIdeaDetailPage(idea: idea),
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
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(idea.title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 15)),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(Icons.person, size: 15, color: Colors.red[700]),
                              const SizedBox(width: 6),
                              Text(idea.owner, style: GoogleFonts.poppins(fontSize: 12)),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(Icons.engineering, size: 15, color: Colors.red[700]),
                              const SizedBox(width: 6),
                              Text('Konsultan: ${idea.konsultan}', style: GoogleFonts.poppins(fontSize: 12)),
                            ],
                          ),
                          if (idea.investor != null) ...[
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Icon(Icons.account_balance_wallet, size: 15, color: Colors.red[700]),
                                const SizedBox(width: 6),
                                Text('Investor: ${idea.investor}', style: GoogleFonts.poppins(fontSize: 12)),
                              ],
                            ),
                          ],
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.green[50],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              idea.status,
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                color: Colors.green,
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
    );
  }
}

class ApproveIdeaModel {
  final String image;
  final String title;
  final String owner;
  final String status;
  final String category;
  final String description;
  final String konsultan;
  final String? investor;
  const ApproveIdeaModel({
    required this.image,
    required this.title,
    required this.owner,
    required this.status,
    required this.category,
    required this.description,
    required this.konsultan,
    this.investor,
  });
}

class ApproveIdeaDetailPage extends StatelessWidget {
  final ApproveIdeaModel idea;
  const ApproveIdeaDetailPage({Key? key, required this.idea}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6F6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.red),
        title: Text('Detail Ide Disetujui', style: GoogleFonts.poppins(color: Colors.red, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Image.asset(
            idea.image,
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
                    Text(idea.title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 22)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.person, size: 18, color: Colors.red[700]),
                        const SizedBox(width: 8),
                        Text(idea.owner, style: GoogleFonts.poppins(fontSize: 14)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      idea.description,
                      style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700]),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Icon(Icons.category, color: Colors.red[700], size: 18),
                        const SizedBox(width: 8),
                        Text(idea.category, style: GoogleFonts.poppins(fontSize: 13)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.engineering, color: Colors.red[700], size: 18),
                        const SizedBox(width: 8),
                        Text('Konsultan: ${idea.konsultan}', style: GoogleFonts.poppins(fontSize: 13)),
                      ],
                    ),
                    if (idea.investor != null) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(Icons.account_balance_wallet, color: Colors.red[700], size: 18),
                          const SizedBox(width: 8),
                          Text('Investor: ${idea.investor}', style: GoogleFonts.poppins(fontSize: 13)),
                        ],
                      ),
                    ],
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.verified, color: Colors.red[700], size: 18),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.green[50],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            idea.status,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.green,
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
    );
  }
}