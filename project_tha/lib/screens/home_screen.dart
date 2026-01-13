import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_button.dart';
import 'user_ideas_page.dart';
import 'chat_list_page.dart';
import 'profile_settings_page.dart';
import '../models/session_manager.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  Future<void> _logout(BuildContext context) async {
    await SessionManager.clear();
    if (!context.mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FD),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF3A3D99), Color(0xFF5B5FC7)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 16,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: FutureBuilder(
                    future: Future.wait([
                      SessionManager.getName(),
                      SessionManager.getEmail(),
                      SessionManager.getRole(),
                    ]),
                    builder: (context, snapshot) {
                      String name = 'Konsultan';
                      String email = '';
                      String role = 'konsultan';

                      if (snapshot.hasData) {
                        final list = snapshot.data as List?;
                        name = (list?[0] as String?) ?? 'Konsultan';
                        email = (list?[1] as String?) ?? '';
                        role = (list?[2] as String?) ?? 'konsultan';
                      }
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  name,
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Balance',
                                  style: GoogleFonts.poppins(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  'Rp. 7.800.000',
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 32,
                                backgroundColor: Colors.white,
                                child: CircleAvatar(
                                  radius: 29,
                                  backgroundImage: AssetImage('assets/boy.png'),
                                  // Ganti dengan asset avatar user
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.verified,
                                      color: Colors.amberAccent,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Verified User',
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                ),
                const SizedBox(height: 28),
                // Menu Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _MenuButton(
                      icon: Icons.add_circle_outline,
                      label: 'Submit Idea',
                      color: Color(0xFF3A3D99),
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(24),
                            ),
                          ),
                          builder: (context) => Padding(
                            padding: EdgeInsets.only(
                              bottom: MediaQuery.of(context).viewInsets.bottom,
                              left: 18,
                              right: 18,
                              top: 24,
                            ),
                            child: _SubmitIdeaForm(),
                          ),
                        );
                      },
                    ),
                    _MenuButton(
                      icon: Icons.description_outlined,
                      label: 'Ide Kamu',
                      color: Color(0xFFB85C38),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => UserIdeasPage(),
                          ),
                        );
                      },
                    ),
                    _MenuButton(
                      icon: Icons.chat_bubble_outline,
                      label: 'Chat Konsultasi',
                      color: Color(0xFF3A3D99),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChatListPage(),
                          ),
                        );
                      },
                    ),
                    _MenuButton(
                      icon: Icons.settings,
                      label: 'Profile Settings',
                      color: Color(0xFF4CAF50),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProfileSettingsPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                Text(
                  'Popular Idea',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF3A3D99),
                  ),
                ),
                const SizedBox(height: 16),
                // List Popular Idea
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return _PopularIdeaCard();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _MenuButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          AnimatedContainer(
            duration: Duration(milliseconds: 200),
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.18),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: color, size: 36),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _PopularIdeaCard extends StatelessWidget {
  const _PopularIdeaCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/coffe.jpg',
              width: size.width * 0.18,
              height: size.width * 0.18,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Coffe Shop Madura',
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF3A3D99),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Lorem Ipsum Dolaramet...',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: Color(0xFF3A3D99),
                child: CircleAvatar(
                  radius: 17,
                  backgroundImage: AssetImage('assets/boy.png'),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Haidar',
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  color: Color(0xFF3A3D99),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

typedef OnFilePicked = void Function(String? fileName);

class _SubmitIdeaForm extends StatefulWidget {
  @override
  State<_SubmitIdeaForm> createState() => _SubmitIdeaFormState();
}

class _SubmitIdeaFormState extends State<_SubmitIdeaForm> {
  final _judulController = TextEditingController();
  final _deskripsiController = TextEditingController();
  final _nominalController = TextEditingController();
  String? _kategori;
  String? _lampiran;
  final List<String> _kategoriList = [
    'Teknologi',
    'Pendidikan',
    'Kuliner',
    'Fashion',
    'Lainnya',
  ];

  @override
  void dispose() {
    _judulController.dispose();
    _deskripsiController.dispose();
    _nominalController.dispose();
    super.dispose();
  }

  void _pickFile() async {
    // Simulasi file picker (karena tidak ada package file picker)
    setState(() {
      _lampiran = 'contoh_lampiran.pdf';
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 60,
              height: 6,
              margin: EdgeInsets.only(bottom: 18),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
          Center(
            child: Text(
              'FEEDBACK FORM',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
          SizedBox(height: 6),
          Center(
            child: Text(
              'Silakan isi form ide kreatif Anda di bawah ini.',
              style: GoogleFonts.poppins(fontSize: 13, color: Colors.black54),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 18),
          CustomTextField(
            hintText: 'Judul Ide',
            icon: Icons.title,
            controller: _judulController,
          ),
          SizedBox(height: 14),
          TextField(
            controller: _deskripsiController,
            maxLines: 4,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.description, color: Colors.deepPurple),
              hintText: 'Deskripsi Ide',
              filled: true,
              fillColor: Colors.white,
              contentPadding: EdgeInsets.symmetric(
                vertical: size.height * 0.022,
                horizontal: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide(
                  color: Colors.deepPurple.shade100,
                  width: 1.5,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide(
                  color: Colors.deepPurple.shade100,
                  width: 1.5,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide(color: Colors.deepPurple, width: 2),
              ),
            ),
            style: TextStyle(fontSize: size.width * 0.045),
          ),
          SizedBox(height: 14),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.deepPurple.shade100, width: 1.5),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _kategori,
                hint: Row(
                  children: [
                    Icon(Icons.category, color: Colors.deepPurple),
                    SizedBox(width: 8),
                    Text(
                      'Kategori Ide',
                      style: TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
                isExpanded: true,
                items: _kategoriList
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) => setState(() => _kategori = val),
              ),
            ),
          ),
          SizedBox(height: 14),
          GestureDetector(
            onTap: _pickFile,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: Colors.deepPurple.shade100,
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.attach_file, color: Colors.deepPurple),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _lampiran ?? 'Lampiran File',
                      style: TextStyle(
                        color: _lampiran == null
                            ? Colors.black54
                            : Colors.black87,
                        fontSize: size.width * 0.045,
                      ),
                    ),
                  ),
                  Icon(Icons.upload_file, color: Colors.deepPurple),
                ],
              ),
            ),
          ),
          SizedBox(height: 14),
          CustomTextField(
            hintText: 'Perkiraan Nominal Modal',
            icon: Icons.monetization_on,
            controller: _nominalController,
            keyboardType: TextInputType.number,
          ),
          SizedBox(height: 22),
          CustomButton(
            text: 'SUBMIT',
            onPressed: () async {
              final judul = _judulController.text.trim();
              final deskripsi = _deskripsiController.text.trim();
              final nominal = _nominalController.text.trim();

              // 1) Kalau bener-bener kosong semua
              final isAllEmpty =
                  judul.isEmpty &&
                  deskripsi.isEmpty &&
                  nominal.isEmpty &&
                  (_kategori == null || _kategori!.isEmpty) &&
                  (_lampiran == null || _lampiran!.isEmpty);

              if (isAllEmpty) {
                _showTopNotification(
                  'Form belum diisi. Silakan isi terlebih dahulu.',
                );
                return;
              }

              // (Opsional tapi recommended) kalau ada yang belum lengkap
              final missing = <String>[];
              if (judul.isEmpty) missing.add('Judul Ide');
              if (deskripsi.isEmpty) missing.add('Deskripsi Ide');
              if (_kategori == null) missing.add('Kategori Ide');
              if (nominal.isEmpty) missing.add('Perkiraan Nominal Modal');

              if (missing.isNotEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Mohon lengkapi: ${missing.join(', ')}'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
                return;
              }

              // 2) Konfirmasi pop up
              final confirmed = await showDialog<bool>(
                context: context,
                useRootNavigator: true,
                builder: (ctx) {
                  return AlertDialog(
                    title: Text('Konfirmasi'),
                    content: Text('Apakah data yang kamu isi sudah benar?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: Text('Cancel'),
                      ),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        child: Text('OK'),
                      ),
                    ],
                  );
                },
              );

              if (confirmed == true) {
                // UI-only: anggap "berhasil"
                _showTopNotification(
                  'Data berhasil disubmit (dummy).',
                  isError: false,
                );

                // Tutup bottom sheet
                Navigator.pop(context);
              }
            },
            isPrimary: true,
          ),

          SizedBox(height: 12),
        ],
      ),
    );
  }

  void _showTopNotification(String message, {bool isError = true}) {
    final overlay = Overlay.of(context, rootOverlay: true);
    if (overlay == null) return;

    final overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: MediaQuery.of(context).padding.top + 12,
        left: 16,
        right: 16,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: isError ? Colors.redAccent : Colors.green,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(
                  isError ? Icons.error_outline : Icons.check_circle_outline,
                  color: Colors.white,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    message,
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    overlay.insert(overlayEntry);

    Future.delayed(const Duration(seconds: 2), () {
      overlayEntry.remove();
    });
  }
}