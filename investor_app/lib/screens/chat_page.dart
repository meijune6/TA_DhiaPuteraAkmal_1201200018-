import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Enum untuk tipe pengirim
enum SenderType { investor, user, konsultan }

class ChatPage extends StatelessWidget {
  const ChatPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChatListPage();
  }
}

class ChatListPage extends StatelessWidget {
  final List<IdeChatModel> ideChats = const [
    IdeChatModel(
      judul: 'Bisnis Laundry Online',
      avatar: 'assets/coffe.jpg',
      lastMessage: 'Terima kasih, proposal Anda menarik.',
      time: '08.10',
      messages: [
        ChatMessage(sender: 'Investor Kamu', senderType: SenderType.investor, text: 'Terima kasih, proposal Anda menarik.', time: '18.00'),
        ChatMessage(sender: 'Konsultan Budi', senderType: SenderType.konsultan, text: 'Bagaimana progress proposal?', time: '17.00'),
        ChatMessage(sender: 'User UMKM', senderType: SenderType.user, text: 'Proposal sudah saya kirimkan.', time: '16.00'),
      ],
    ),
    IdeChatModel(
      judul: 'Kopi Susu Kekinian',
      avatar: 'assets/coffe.jpg',
      lastMessage: 'Silakan update progress bisnisnya.',
      time: '07.55',
      messages: [
        ChatMessage(sender: 'Investor Kamu', senderType: SenderType.investor, text: 'Silakan update progress bisnisnya.', time: '17.05'),
        ChatMessage(sender: 'User UMKM', senderType: SenderType.user, text: 'Masih proses riset pasar.', time: '17.01'),
        ChatMessage(sender: 'Konsultan Budi', senderType: SenderType.konsultan, text: 'Bagaimana progress ide kopi susu?', time: '17.00'),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.green[700],
      appBar: AppBar(
        backgroundColor: Colors.green[700],
        elevation: 0,
        title: Text('Chat Bisnis', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, height: 1.3, color: Colors.white)),
        automaticallyImplyLeading: false,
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
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.green[700],
      appBar: AppBar(
        backgroundColor: Colors.green[700],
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
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.call, color: Colors.white)),
          IconButton(onPressed: () {}, icon: Icon(Icons.attach_file, color: Colors.white)),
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
                  final isMe = msg.senderType == SenderType.investor;
                  final isKonsultan = msg.senderType == SenderType.konsultan;
                  final isUser = msg.senderType == SenderType.user;
                  Color bubbleColor = isMe
                      ? Colors.green.withOpacity(0.7)
                      : isKonsultan
                          ? Color(0xFFEDEDED)
                          : Color(0xFFB3A7F6).withOpacity(0.7);
                  double maxBubbleWidth = size.width * 0.75;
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
                      top: i == 0 ? 0 : size.height * 0.008,
                      bottom: size.height * 0.008,
                      left: isMe ? size.width * 0.15 : 0,
                      right: isMe ? 0 : size.width * 0.15,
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
                                      fontSize: size.width * 0.032,
                                      color: isKonsultan
                                          ? Colors.green[700]
                                          : Color(0xFF3A3D99),
                                      fontWeight: FontWeight.w600,
                                      height: 1.3,
                                      decoration: TextDecoration.none,
                                    ),
                                  ),
                                ),
                                Container(
                                  constraints: BoxConstraints(maxWidth: maxBubbleWidth),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: size.width * 0.035,
                                    vertical: size.width * 0.025,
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
                                        style: GoogleFonts.poppins(fontSize: size.width * 0.038, height: 1.3, decoration: TextDecoration.none),
                                      ),
                                      SizedBox(height: 2),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            msg.time,
                                            style: TextStyle(
                                              fontSize: size.width * 0.03,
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
                                    horizontal: size.width * 0.035,
                                    vertical: size.width * 0.025,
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
                                        style: GoogleFonts.poppins(fontSize: size.width * 0.038, height: 1.3, decoration: TextDecoration.none),
                                      ),
                                      SizedBox(height: 2),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            msg.time,
                                            style: TextStyle(
                                              fontSize: size.width * 0.03,
                                              color: Colors.black45,
                                              height: 1.3,
                                              decoration: TextDecoration.none,
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 4),
                                            child: Icon(Icons.check, size: 13, color: Colors.green),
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
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Ketik pesan...'
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send, color: Colors.green[700]),
                  onPressed: () {
                    if (_controller.text.trim().isNotEmpty) {
                      setState(() {
                        messages.add(ChatMessage(
                          sender: 'Investor Kamu',
                          senderType: SenderType.investor,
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