import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Tambahkan enum untuk tipe pengirim
enum SenderType { user, konsultan, investor }

class ChatListPage extends StatelessWidget {
  final List<IdeChatModel> ideChats = const [
    IdeChatModel(
      judul: 'Aplikasi Laundry Online',
      avatar: 'assets/coffe.jpg',
      lastMessage: 'Proposal sudah kami terima, terima kasih.',
      time: '08.10',
      messages: [
        ChatMessage(sender: 'Konsultan Budi', senderType: SenderType.konsultan, text: 'Selamat pagi, ada update proposal? 😊', time: '18.00'),
        ChatMessage(sender: 'Kamu (User)', senderType: SenderType.user, text: 'Oke, siap kak!', time: '18.00'),
        ChatMessage(sender: 'Investor PT. Modal Ventura', senderType: SenderType.investor, text: 'Proposal sudah kami terima, terima kasih.', time: '18.00'),
        ChatMessage(sender: 'Konsultan Budi', senderType: SenderType.konsultan, text: 'Jangan lupa update proposal ya!', time: '18.00'),
        ChatMessage(sender: 'Kamu (User)', senderType: SenderType.user, text: 'Baik, akan saya update hari ini.', time: '18.00'),
      ],
    ),
    IdeChatModel(
      judul: 'Kopi Susu Kekinian',
      avatar: 'assets/coffe.jpg',
      lastMessage: 'Jangan lupa update proposal ya!',
      time: '07.55',
      messages: [
        ChatMessage(sender: 'Konsultan Budi', senderType: SenderType.konsultan, text: 'Bagaimana progress ide kopi susu?', time: '17.00'),
        ChatMessage(sender: 'Kamu (User)', senderType: SenderType.user, text: 'Masih proses riset pasar, kak.', time: '17.01'),
        ChatMessage(sender: 'Investor PT. Modal Ventura', senderType: SenderType.investor, text: 'Jika butuh modal, silakan ajukan proposal.', time: '17.05'),
      ],
    ),
    IdeChatModel(
      judul: 'Marketplace UMKM',
      avatar: 'assets/coffe.jpg',
      lastMessage: 'Jika butuh modal, silakan ajukan proposal.',
      time: '07.30',
      messages: [
        ChatMessage(sender: 'Kamu (User)', senderType: SenderType.user, text: 'Saya ingin konsultasi terkait marketplace UMKM.', time: '16.00'),
        ChatMessage(sender: 'Konsultan Budi', senderType: SenderType.konsultan, text: 'Tentu, silakan ajukan pertanyaan.', time: '16.01'),
        ChatMessage(sender: 'Investor PT. Modal Ventura', senderType: SenderType.investor, text: 'Kami tertarik jika ada inovasi baru.', time: '16.05'),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Color(0xFF3A3D99),
      appBar: AppBar(
        backgroundColor: Color(0xFF3A3D99),
        elevation: 0,
        title: Text('Chat Ide Kamu', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, height: 1.3, decoration: TextDecoration.none)),
      ),
      body: Column(
        children: [
          SizedBox(height: 12),
          // Avatar row (ide)
          SizedBox(
            height: 60,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: ideChats.length,
              separatorBuilder: (_, __) => SizedBox(width: 12),
              itemBuilder: (context, i) {
                return CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage(ideChats[i].avatar),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 18),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
              ),
              child: ListView.separated(
                padding: EdgeInsets.only(top: 24, left: 12, right: 12),
                itemCount: ideChats.length,
                separatorBuilder: (_, __) => SizedBox(height: 8),
                itemBuilder: (context, i) {
                  final ide = ideChats[i];
                  return ListTile(
                    leading: CircleAvatar(
                      radius: 26,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 23,
                        backgroundImage: AssetImage(ide.avatar),
                      ),
                    ),
                    title: Text(ide.judul, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                    subtitle: Text(ide.lastMessage, maxLines: 1, overflow: TextOverflow.ellipsis),
                    trailing: Text(ide.time, style: TextStyle(color: Colors.black54, fontSize: 13)),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChatRoomPage(ide: ide),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class IdeChatModel {
  final String judul;
  final String avatar;
  final String lastMessage;
  final String time;
  final List<ChatMessage> messages;
  const IdeChatModel({
    required this.judul,
    required this.avatar,
    required this.lastMessage,
    required this.time,
    required this.messages,
  });
}

class ChatMessage {
  final String sender;
  final SenderType senderType;
  final String text;
  final String time;
  const ChatMessage({required this.sender, required this.senderType, required this.text, required this.time});
}

class ChatRoomPage extends StatefulWidget {
  final IdeChatModel ide;
  const ChatRoomPage({required this.ide});

  @override
  State<ChatRoomPage> createState() => _ChatRoomPageState();
}

class _ChatRoomPageState extends State<ChatRoomPage> {
  late List<ChatMessage> messages;
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    messages = List.from(widget.ide.messages);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF3A3D99),
      appBar: AppBar(
        backgroundColor: Color(0xFF3A3D99),
        elevation: 0,
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage(widget.ide.avatar),
            ),
            SizedBox(width: 10),
            Flexible(
              child: Text(
                widget.ide.judul,
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.call)),
          IconButton(onPressed: () {}, icon: Icon(Icons.attach_file)),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
              ),
              child: ListView.builder(
                padding: EdgeInsets.fromLTRB(12, 18, 12, 32),
                itemCount: messages.length,
                itemBuilder: (context, i) {
                  final msg = messages[i];
                  final isMe = msg.senderType == SenderType.user;
                  final isKonsultan = msg.senderType == SenderType.konsultan;
                  final isInvestor = msg.senderType == SenderType.investor;
                  Color bubbleColor = isMe
                      ? Color(0xFFB3A7F6).withOpacity(0.7)
                      : isKonsultan
                          ? Color(0xFFEDEDED)
                          : Color(0xFFD6F5D6);
                  double maxBubbleWidth = MediaQuery.of(context).size.width * 0.75;
                  BorderRadius borderRadius = isMe
                      ? BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                          bottomLeft: Radius.circular(12),
                          bottomRight: Radius.circular(2),
                        )
                      : BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                          bottomRight: Radius.circular(12),
                          bottomLeft: Radius.circular(2),
                        );
                  return Padding(
                    padding: EdgeInsets.only(
                      top: i == 0 ? 0 : MediaQuery.of(context).size.height * 0.008,
                      bottom: MediaQuery.of(context).size.height * 0.008,
                      left: isMe ? MediaQuery.of(context).size.width * 0.15 : 0,
                      right: isMe ? 0 : MediaQuery.of(context).size.width * 0.15,
                    ),
                    child: Row(
                      mainAxisAlignment:
                          isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!isMe) ...[
                          Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(left: 4, bottom: 2),
                                  child: Text(
                                    msg.sender,
                                    style: GoogleFonts.poppins(
                                      fontSize: MediaQuery.of(context).size.width * 0.032,
                                      color: isKonsultan
                                          ? Color(0xFF3A3D99)
                                          : Colors.green[700],
                                      fontWeight: FontWeight.w600,
                                      height: 1.3,
                                      decoration: TextDecoration.none,
                                    ),
                                  ),
                                ),
                                Container(
                                  constraints: BoxConstraints(maxWidth: maxBubbleWidth),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: MediaQuery.of(context).size.width * 0.035,
                                    vertical: MediaQuery.of(context).size.width * 0.025,
                                  ),
                                  decoration: BoxDecoration(
                                    color: bubbleColor,
                                    borderRadius: borderRadius,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        msg.text,
                                        style: GoogleFonts.poppins(fontSize: MediaQuery.of(context).size.width * 0.038, height: 1.3, decoration: TextDecoration.none),
                                      ),
                                      SizedBox(height: 2),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            msg.time,
                                            style: TextStyle(
                                              fontSize: MediaQuery.of(context).size.width * 0.03,
                                              color: Colors.black45,
                                              height: 1.3,
                                              decoration: TextDecoration.none,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        if (isMe) ...[
                          Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Container(
                                  constraints: BoxConstraints(maxWidth: maxBubbleWidth),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: MediaQuery.of(context).size.width * 0.035,
                                    vertical: MediaQuery.of(context).size.width * 0.025,
                                  ),
                                  decoration: BoxDecoration(
                                    color: bubbleColor,
                                    borderRadius: borderRadius,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        msg.text,
                                        style: GoogleFonts.poppins(fontSize: MediaQuery.of(context).size.width * 0.038, height: 1.3, decoration: TextDecoration.none),
                                      ),
                                      SizedBox(height: 2),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            msg.time,
                                            style: TextStyle(
                                              fontSize: MediaQuery.of(context).size.width * 0.03,
                                              color: Colors.black45,
                                              height: 1.3,
                                              decoration: TextDecoration.none,
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 4),
                                            child: Icon(Icons.check, size: 13, color: Colors.blue),
                                          ),
                                        ],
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
                  );
                },
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Type your message...',
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send, color: Color(0xFF3A3D99)),
                  onPressed: () {
                    if (_controller.text.trim().isNotEmpty) {
                      setState(() {
                        messages.add(ChatMessage(
                          sender: 'Kamu (User)',
                          senderType: SenderType.user,
                          text: _controller.text.trim(),
                          time: '18.01',
                        ));
                        _controller.clear();
                      });
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
} 