import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class UserIdeasPage extends StatelessWidget {
  final List<IdeaModel> _userIdeas = const [
    IdeaModel(
      judul: 'Aplikasi Laundry Online',
      deskripsi: 'Platform untuk laundry dengan pickup & delivery.',
      status: IdeaStatus.diterima,
      konsultan: KonsultanModel(nama: 'Budi Santoso', kontak: '08123456789'),
      investor: InvestorModel(nama: 'PT. Modal Ventura', kontak: 'invest@modalventura.com'),
    ),
    IdeaModel(
      judul: 'Kopi Susu Kekinian',
      deskripsi: 'Kedai kopi dengan varian rasa unik.',
      status: IdeaStatus.terlampir,
      konsultan: KonsultanModel(nama: 'Siti Aminah', kontak: '082233445566'),
    ),
    IdeaModel(
      judul: 'Marketplace UMKM',
      deskripsi: 'Tempat jual beli produk UMKM lokal.',
      status: IdeaStatus.revisi,
      konsultan: KonsultanModel(nama: 'Dewi Lestari', kontak: '081122334455'),
      catatan: 'Apaka keunggulannya dan fokuskan ke satu produk aja',
    ),
    IdeaModel(
      judul: 'Jasa Titip Beli',
      deskripsi: 'Jastip barang luar negeri.',
      status: IdeaStatus.ditolak,
      konsultan: KonsultanModel(nama: 'Andi Wijaya', kontak: '08987654321'),
      catatan: 'Ditolak karena belum ada perhitungan pajak/bea masuk dan alur refund belum jelas.',
    ),
  ];

  Color _statusColor(IdeaStatus status) {
    switch (status) {
      case IdeaStatus.diterima:
        return Colors.green;
      case IdeaStatus.terlampir:
        return Colors.blue;
      case IdeaStatus.revisi:
        return Colors.orange;
      case IdeaStatus.ditolak:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _statusText(IdeaStatus status) {
    switch (status) {
      case IdeaStatus.diterima:
        return 'Diterima';
      case IdeaStatus.terlampir:
        return 'Terlampir';
      case IdeaStatus.revisi:
        return 'Revisi';
      case IdeaStatus.ditolak:
        return 'Ditolak';
      default:
        return '-';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ide Kamu', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Color(0xFF3A3D99),
        elevation: 0.5,
      ),
      backgroundColor: const Color(0xFFF3F6FD),
      body: ListView.separated(
        padding: const EdgeInsets.all(18),
        itemCount: _userIdeas.length,
        separatorBuilder: (_, __) => SizedBox(height: 12),
        itemBuilder: (context, i) {
          final idea = _userIdeas[i];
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
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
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
                  Icon(Icons.lightbulb, color: _statusColor(idea.status), size: 32),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          idea.judul,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Color(0xFF3A3D99),
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          idea.deskripsi,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.black54,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 10),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _statusColor(idea.status).withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _statusText(idea.status),
                      style: GoogleFonts.poppins(
                        color: _statusColor(idea.status),
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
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

// Model data ide, konsultan, investor
class IdeaModel {
  final String judul;
  final String deskripsi;
  final IdeaStatus status;
  final KonsultanModel konsultan;
  final InvestorModel? investor;
  final String? catatan;
  const IdeaModel({
    required this.judul,
    required this.deskripsi,
    required this.status,
    required this.konsultan,
    this.investor,
    this.catatan,
  });
}

enum IdeaStatus { diterima, terlampir, revisi, ditolak }

class KonsultanModel {
  final String nama;
  final String kontak;
  const KonsultanModel({required this.nama, required this.kontak});
}

class InvestorModel {
  final String nama;
  final String kontak;
  const InvestorModel({required this.nama, required this.kontak});
}

// Halaman detail ide
class IdeaDetailPage extends StatelessWidget {
  final IdeaModel idea;
  const IdeaDetailPage({required this.idea});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Ide', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Color(0xFF3A3D99),
        elevation: 0.5,
      ),
      backgroundColor: const Color(0xFFF3F6FD),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              idea.judul,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 22,
                color: Color(0xFF3A3D99),
              ),
            ),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _statusText(idea.status),
                style: GoogleFonts.poppins(
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
            SizedBox(height: 18),
            Text(
              'Deskripsi',
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            SizedBox(height: 6),
            Text(
              idea.deskripsi,
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.black87),
            ),
if (idea.status == IdeaStatus.ditolak &&
    idea.catatan != null &&
    idea.catatan!.trim().isNotEmpty) ...[
  SizedBox(height: 18),
  Text(
    'Alasan Ditolak',
    style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 16),
  ),
  SizedBox(height: 6),
  Container(
    width: double.infinity,
    padding: EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.red.withOpacity(0.08),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.red.withOpacity(0.25)),
    ),
    child: Text(
      idea.catatan!,
      style: GoogleFonts.poppins(fontSize: 14, color: Colors.black87),
    ),
  ),
],
            SizedBox(height: 18),
            Text(
              'Konsultan Pembimbing',
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            SizedBox(height: 6),
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(Icons.person, color: Color(0xFF3A3D99)),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          idea.konsultan.nama,
                          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 15),
                        ),
                        Text(
                          idea.konsultan.kontak,
                          style: GoogleFonts.poppins(fontSize: 13, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (idea.status == IdeaStatus.diterima && idea.investor != null) ...[
              SizedBox(height: 18),
              Text(
                'Investor',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              SizedBox(height: 6),
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.account_balance_wallet, color: Colors.green),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            idea.investor!.nama,
                            style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 15),
                          ),
                          Text(
                            idea.investor!.kontak,
                            style: GoogleFonts.poppins(fontSize: 13, color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _statusText(IdeaStatus status) {
    switch (status) {
      case IdeaStatus.diterima:
        return 'Diterima';
      case IdeaStatus.terlampir:
        return 'Terlampir';
      case IdeaStatus.revisi:
        return 'Revisi';
      case IdeaStatus.ditolak:
        return 'Ditolak';
      default:
        return '-';
    }
  }
}