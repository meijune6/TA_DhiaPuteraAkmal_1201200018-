import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class InvestmentPage extends StatelessWidget {
  const InvestmentPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final investments = [
      InvestmentModel(
        image: 'assets/coffe.jpg',
        title: 'Kopi Susu Kekinian',
        description: 'Bisnis kopi susu kekinian dengan konsep modern dan harga terjangkau, menyasar pasar milenial.',
        owner: 'Budi Santoso',
        estimate: 25000000,
        proposalUrl: 'https://example.com/proposal_kopi.pdf',
        investor: 'Mr. Investor',
        konsultan: 'Konsultan Budi',
      ),
      InvestmentModel(
        image: 'assets/boy.png',
        title: 'Laundry Online',
        description: 'Aplikasi laundry online yang memudahkan UMKM laundry menerima order dan pembayaran digital.',
        owner: 'Siti Aminah',
        estimate: 15000000,
        proposalUrl: 'https://example.com/proposal_laundry.pdf',
        investor: 'Mr. Investor',
        konsultan: 'Konsultan Sari',
      ),
    ];
    return Scaffold(
      backgroundColor: const Color(0xFFF6FDF6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: Text('Investasi Saya', style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold)),
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(18),
        itemCount: investments.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, i) {
          final inv = investments[i];
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => InvestmentDetailPage(investment: inv),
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
                      inv.image,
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
                          Text(inv.title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(height: 6),
                          Text(inv.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: GoogleFonts.poppins(fontSize: 13, color: Colors.black54)),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(Icons.person, size: 16, color: Colors.green[700]),
                              const SizedBox(width: 6),
                              Text(inv.owner, style: GoogleFonts.poppins(fontSize: 12)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.attach_money, size: 16, color: Colors.green[700]),
                              const SizedBox(width: 6),
                              Text('Rp ${inv.estimate.toString()}', style: GoogleFonts.poppins(fontSize: 12)),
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

class InvestmentModel {
  final String image;
  final String title;
  final String description;
  final String owner;
  final int estimate;
  final String proposalUrl;
  final String investor;
  final String konsultan;
  const InvestmentModel({
    required this.image,
    required this.title,
    required this.description,
    required this.owner,
    required this.estimate,
    required this.proposalUrl,
    required this.investor,
    required this.konsultan,
  });
}

class InvestmentDetailPage extends StatelessWidget {
  final InvestmentModel investment;
  const InvestmentDetailPage({required this.investment, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color(0xFFF6FDF6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: Text('Detail Investasi', style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold)),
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
              investment.image,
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
                Text(investment.title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 22)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.person, size: 18, color: Colors.green[700]),
                    const SizedBox(width: 8),
                    Text(investment.owner, style: GoogleFonts.poppins(fontSize: 14)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.attach_money, size: 18, color: Colors.green[700]),
                    const SizedBox(width: 8),
                    Text('Estimasi Dana: Rp ${investment.estimate}', style: GoogleFonts.poppins(fontSize: 14)),
                  ],
                ),
                const SizedBox(height: 18),
                Text(investment.description, style: GoogleFonts.poppins(fontSize: 15, color: Colors.black87)),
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
                const SizedBox(height: 24),
                Row(
                  children: [
                    Icon(Icons.account_balance_wallet, color: Colors.green[700]),
                    const SizedBox(width: 8),
                    Text('Investor: ${investment.investor}', style: GoogleFonts.poppins(fontSize: 14)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.support_agent, color: Colors.green[700]),
                    const SizedBox(width: 8),
                    Text('Konsultan: ${investment.konsultan}', style: GoogleFonts.poppins(fontSize: 14)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
} 